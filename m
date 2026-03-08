From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: 685 -> 691
Date: Sun, 08 Mar 2026 22:20:12 +0000
Message-ID: <482131.c4020142255@nixpkgs.nixlore.dev>
In-Reply-To: <482131@nixpkgs.nixlore.dev>
References: <482131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482131#issuecomment-4020142255
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke my setup, I can no longer type into my pager when searching with `/` since I use the `kitty` terminal.

The full issue is documented at https://unix.stackexchange.com/questions/804811/less-doesnt-let-me-type-after-using-to-search

Notably:
> That was a known issue in versions of less from 686 to 691

If I `nix shell github:nixos/nixpkgs/nixos-25.11#less` then I get less 679. which allows me to type into the pager when searching with `/` again.
