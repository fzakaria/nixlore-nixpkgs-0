From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tack: init at 1.0.0; init module
Date: Wed, 01 Jul 2026 15:45:46 +0000
Message-ID: <533815.rc3507295894@nixpkgs.nixlore.dev>
In-Reply-To: <533815.patch.de643f257ba6@nixpkgs.nixlore.dev>
References: <533815@nixpkgs.nixlore.dev> <533815.patch.de643f257ba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533815#discussion_r3507295894
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tack/package.nix b/pkgs/by-name/ta/tack/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  useWildLinker,
> +  nix-update-script,
> +}:
> +let
> +  # wild is only used on Linux tier-1 arches.
> +  hasWild =

Can't we check if this linker is available on the platform we are building on instead? I think the function for that is availableOn.
