From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fleet-{desktop,orbit}: init at 1.55.0
Date: Sat, 30 May 2026 13:35:48 +0000
Message-ID: <525702.rc3328812133@nixpkgs.nixlore.dev>
In-Reply-To: <525702.patch.7e52e1b78e19@nixpkgs.nixlore.dev>
References: <525702@nixpkgs.nixlore.dev> <525702.patch.7e52e1b78e19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525702#discussion_r3328812133
X-GitHub-Login: tomasriveral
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

Some parts of the project are under different licenses. See https://github.com/fleetdm/fleet/blob/main/LICENSE
