From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pumpkin: init at 0-unstable-2026-07-25; nixos/pumpkin: init module
Date: Fri, 14 Aug 2026 14:55:41 +0000
Message-ID: <545183.rc3784808799@nixpkgs.nixlore.dev>
In-Reply-To: <545183.patch.d7674e2817bf@nixpkgs.nixlore.dev>
References: <545183@nixpkgs.nixlore.dev> <545183.patch.d7674e2817bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545183#discussion_r3784808799
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pumpkin/package.nix b/pkgs/by-name/pu/pumpkin/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    rev = "0dfaf5d213e9bc281defa8315945160eddbc7f47";
> +    hash = "sha256-b2Ws2zUPouJWFDEeqr3zJ+l0G4BQNg+pYo21LBQDSzk=";
> +    fetchSubmodules = true;
> +  };
> +
> +  cargoPatches = [
> +    (fetchpatch {
> +      url = "https://github.com/Pumpkin-MC/Pumpkin/commit/f7d776051494f3e23a75fd22d717b6cc9cd1118b.patch";

That patch is not merged, please vendor it instead and link the PR where it is from.
