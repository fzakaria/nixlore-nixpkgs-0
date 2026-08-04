From: "AdrielVelazquez" <AdrielVelazquez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fleet-{desktop,orbit}: init at 1.55.0
Date: Tue, 04 Aug 2026 20:15:18 +0000
Message-ID: <525702.rc3715854508@nixpkgs.nixlore.dev>
In-Reply-To: <525702.rc3714568912@nixpkgs.nixlore.dev>
References: <525702@nixpkgs.nixlore.dev> <525702.rc3714568912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525702#discussion_r3715854508
X-GitHub-Login: AdrielVelazquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fleet-orbit/package.nix b/pkgs/by-name/fl/fleet-orbit/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  fetchFromGitHub,
> +  nixosTests,
> +  versionCheckHook,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "fleet-orbit";
> +  version = "1.55.0";

Version 1.58.0 added additional files I need to patch, which would require a re-review. I would love if this was merged at this version, and I can follow up with the 1.58.0 upgrade.
