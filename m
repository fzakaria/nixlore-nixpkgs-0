From: "brsvh" <brsvh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux_zen: installs vmlinuz instead of bzImage on x86_64-linux
Date: Sun, 28 Jun 2026 18:53:03 +0000
Message-ID: <535850.c4827066214@nixpkgs.nixlore.dev>
In-Reply-To: <535850@nixpkgs.nixlore.dev>
References: <535850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535850#issuecomment-4827066214
X-GitHub-Login: brsvh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporarily workaround via `system.boot.loader.kernelFile = "vmlinuz";` for my case.
