From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin-desktop: 2.0.0 -> 2.0.0-unstable-2026-08-31
Date: Thu, 22 Oct 2026 15:35:27 +0000
Message-ID: <575247.rc4350338888@nixpkgs.nixlore.dev>
In-Reply-To: <575247.rc4330655973@nixpkgs.nixlore.dev>
References: <575247@nixpkgs.nixlore.dev> <575247.rc4330655973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575247#discussion_r4350338888
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-desktop/package.nix b/pkgs/by-name/je/jellyfin-desktop/package.nix
> @@ -15,13 +15,13 @@
>  }:
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "jellyfin-desktop";
> -  version = "2.0.0";
> +  version = "2.0.0-unstable-2026-08-31";

I think we need to stay with `-unstable-`? https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning states:

> If a package is a commit from a repository without a version assigned, then the `version` attribute should be the latest upstream version preceding that commit, followed by `-unstable-` and the date of the (fetched) commit. The date must be in `"YYYY-MM-DD"` format.
>
> Example: Given a project had its latest releases `2.2` in November 2021 and `3.0` in January 2022, a commit authored on March 15, 2022 for an upcoming bugfix release `2.2.1` would have `version = "2.2-unstable-2022-03-15"`.
