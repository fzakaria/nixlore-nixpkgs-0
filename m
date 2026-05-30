From: "AdrielVelazquez" <AdrielVelazquez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fleet-{desktop,orbit}: init at 1.55.0
Date: Sat, 30 May 2026 21:16:05 +0000
Message-ID: <525702.rc3329334090@nixpkgs.nixlore.dev>
In-Reply-To: <525702.rc3328812133@nixpkgs.nixlore.dev>
References: <525702@nixpkgs.nixlore.dev> <525702.rc3328812133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525702#discussion_r3329334090
X-GitHub-Login: AdrielVelazquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fleet-orbit/package.nix b/pkgs/by-name/fl/fleet-orbit/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    inherit (nixosTests) orbit;
> +  };
> +
> +  meta = {
> +    description = "Fleet's lightweight osquery manager";
> +    homepage = "https://github.com/fleetdm/fleet";
> +    changelog = "https://github.com/fleetdm/fleet/releases/tag/orbit-v${version}";
> +    license = lib.licenses.mit;

The ones under CC are just the docs, which aren't included in the binary. 

I'm going to leave it in the package the  license since it's not here. 
https://spdx.org/licenses/

Looks like MIT Expat is the Same as MIT (From a quick google search, I'm by no means an expert on this)

https://www.tldrlegal.com/license/mit-license
