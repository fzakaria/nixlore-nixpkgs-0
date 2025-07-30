From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbootxyz-efi: 2.0.82 -> 2.0.87; modernize
Date: Wed, 30 Jul 2025 22:29:02 +0000
Message-ID: <428898.c3138011521@nixpkgs.nixlore.dev>
In-Reply-To: <428898@nixpkgs.nixlore.dev>
References: <428898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428898#issuecomment-3138011521
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Picked a random PR and ran this to confirm that the same activation error happens regardless of this patch:

```
$ nixpkgs-review pr 429693 -p netbootxyz-efi
...
┃ error: builder for '/nix/store/2vpqacmjj5x9p7lxd87ryxfbqcrw0m0z-review-shell.drv' failed with exit code 126;
┃        last 1 log lines:
┃        > /nix/store/wh4pfajrrg24pziy70g6q1zsc2s4dpb4-stdenv-darwin/setup: line 865: source: /nix/store/klc8yyg9wy708z2hkb7kibkjns4vbd3y-netboot.xyz-efi-2.0.82: cannot execute binary file
┃        For full logs, run:
┃          nix log /nix/store/2vpqacmjj5x9p7lxd87ryxfbqcrw0m0z-review-shell.drv
```
