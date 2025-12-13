From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ubpm: 0.10.0 -> 0.13.0-unstable-2025-10-18, migrate to pkgs/by-name, migrate from `Qt5` to `Qt6`
Date: Sat, 13 Dec 2025 05:22:40 +0000
Message-ID: <460553.rc2616085349@nixpkgs.nixlore.dev>
In-Reply-To: <460553.rc2609616393@nixpkgs.nixlore.dev>
References: <460553@nixpkgs.nixlore.dev> <460553.rc2609616393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460553#discussion_r2616085349
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ub/ubpm/package.nix b/pkgs/by-name/ub/ubpm/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  qt6,
> +  udev,
> +  pkg-config,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "ubpm";
> +  version = "1.13.0-unstable-2025-09-17";

Thank you for the review. I have updated this. It references the same commit, so no hash change is needed.
