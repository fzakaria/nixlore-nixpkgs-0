From: "AdrielVelazquez" <AdrielVelazquez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fleet-{desktop,orbit}: init at 1.55.0
Date: Sat, 30 May 2026 20:39:06 +0000
Message-ID: <525702.rc3329279022@nixpkgs.nixlore.dev>
In-Reply-To: <525702.rc3328809109@nixpkgs.nixlore.dev>
References: <525702@nixpkgs.nixlore.dev> <525702.rc3328809109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525702#discussion_r3329279022
X-GitHub-Login: AdrielVelazquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fleet-orbit/package.nix b/pkgs/by-name/fl/fleet-orbit/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "fleetdm";
> +    repo = "fleet";
> +    rev = commit;
> +    hash = "sha256-gaS6A9Zfpb/VMQMAO5qI0lIaohD8jj4KWFRTU0OeqMo=";
> +  };

Fleetdm uses a different release name for orbit 

https://github.com/fleetdm/fleet/releases/tag/orbit-v1.55.0

I'll pin  the version name to specifically orbit since that's the main package I'm packaging. They just happen to all be within the same repo.
