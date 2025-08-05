From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] internalallthethings: init at 0-unstable-2025-08-03
Date: Tue, 05 Aug 2025 14:52:03 +0000
Message-ID: <431024.rc2254601395@nixpkgs.nixlore.dev>
In-Reply-To: <431024.rc2253164373@nixpkgs.nixlore.dev>
References: <431024@nixpkgs.nixlore.dev> <431024.rc2253164373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431024#discussion_r2254601395
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/internalallthethings/package.nix b/pkgs/by-name/in/internalallthethings/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ...
> +}:
> +let
> +  inherit (python3Packages) mkdocs mkdocs-material;
> +in
> +stdenvNoCC.mkDerivation {
> +  pname = "internalallthethings";
> +  version = "unstable-2025-08-03";

How about just the date? Saw this in a few other packages too
