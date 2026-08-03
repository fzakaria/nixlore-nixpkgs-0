From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtail: enable `__structuredAttrs`
Date: Mon, 03 Aug 2026 19:43:46 +0000
Message-ID: <548645.c5170953151@nixpkgs.nixlore.dev>
In-Reply-To: <548645@nixpkgs.nixlore.dev>
References: <548645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548645#issuecomment-5170953151
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did it just segfault my nix 🫪
```
downloading 'https://github.com/just1602/nixpkgs/archive/push_lwvvpzolsksr.tar.gz'...
*** bit out of range 0 - FD_SETSIZE on fd_set ***: terminated
[1]    1111770 abort (core dumped)  nix-build -E  --argstr "remote" "just1602:push_lwvvpzolsksr" --cores 10 -v
``
