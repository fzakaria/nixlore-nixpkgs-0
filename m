From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] balatro: add support for Google Play and Xbox PC editions
Date: Thu, 12 Feb 2026 10:11:51 +0000
Message-ID: <487860.rc2797959057@nixpkgs.nixlore.dev>
In-Reply-To: <487860.patch.5122924f493a@nixpkgs.nixlore.dev>
References: <487860@nixpkgs.nixlore.dev> <487860.patch.5122924f493a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487860#discussion_r2797959057
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
> @@ -64,7 +64,22 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook preBuild
>      tmpdir=$(mktemp -d)
>      7z x ${finalAttrs.src} -o$tmpdir -y
> -    ${if withLinuxPatch then "patch $tmpdir/globals.lua -i ${./globals.patch}" else ""}

Annoyingly GitHub _still_ doesn't allow us to comment on commit messages.

---

> Moreover, it curtailed future the ability
> to make the patch more dynamic in the future.

There's a "future" too many.
