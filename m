From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncoid: `pv 1.11.0` causes coredump due to new use of `setitimer` syscall
Date: Sun, 28 Jun 2026 16:49:00 +0000
Message-ID: <536222.c4826753220@nixpkgs.nixlore.dev>
In-Reply-To: <536222@nixpkgs.nixlore.dev>
References: <536222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536222#issuecomment-4826753220
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed with https://github.com/NixOS/nixpkgs/pull/536167
