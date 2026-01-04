From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix on aarch64-darwin (all nix versions probably)
Date: Sun, 04 Jan 2026 20:12:17 +0000
Message-ID: <476794.c3708389536@nixpkgs.nixlore.dev>
In-Reply-To: <476794@nixpkgs.nixlore.dev>
References: <476794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476794#issuecomment-3708389536
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a segfault in Nix proper, not related to mdBook.

> ```
> /nix/var/nix/builds/nix-97496-3659740541/nix-test/flakes/shebang/nonFlake/shebang.sh: line 6: 84675 Segmentation fault: 11     foo
> ```

@NixOS/nix-team any ideas?
