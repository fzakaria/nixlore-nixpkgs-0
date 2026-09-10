From: "ConnorNelson" <ConnorNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 4.115.0 -> 4.134.0
Date: Thu, 10 Sep 2026 00:19:15 +0000
Message-ID: <556473.c5610659248@nixpkgs.nixlore.dev>
In-Reply-To: <556473@nixpkgs.nixlore.dev>
References: <556473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556473#issuecomment-5610659248
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS test passes locally on x86_64-linux with KVM at df85876f6688.
code-server starts, port 4444 opens, and the HTTP check passes;
the VM test completes in 22 seconds.

The previous x86_64 CI attempt failed downloading an npm dependency.
The aarch64 attempt lacked KVM and timed out waiting for the guest shell.
Retrying to see whether these failures persist.

@ofborg test code-server
