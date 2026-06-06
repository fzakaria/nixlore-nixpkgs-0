From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fleet-{desktop,orbit}: init at 1.55.0
Date: Sat, 06 Jun 2026 21:05:30 +0000
Message-ID: <525702.rc3368234298@nixpkgs.nixlore.dev>
In-Reply-To: <525702.patch.7e52e1b78e19@nixpkgs.nixlore.dev>
References: <525702@nixpkgs.nixlore.dev> <525702.patch.7e52e1b78e19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525702#discussion_r3368234298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fleet-orbit/package.nix b/pkgs/by-name/fl/fleet-orbit/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  goFlags = [ "-buildvcs=false" ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X=github.com/fleetdm/fleet/v4/orbit/pkg/build.Version=${finalAttrs.version}"
> +    "-X=github.com/fleetdm/fleet/v4/orbit/pkg/build.Commit=${commit}"
> +    "-X=github.com/fleetdm/fleet/v4/orbit/pkg/build.Date=${date}"

Please mock this date to 1970-01-01
