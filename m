From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k0s: init at 1.35.2+k0s.0
Date: Mon, 12 Jan 2026 16:02:23 +0000
Message-ID: <479140.rc2682917807@nixpkgs.nixlore.dev>
In-Reply-To: <479140.rc2682764673@nixpkgs.nixlore.dev>
References: <479140@nixpkgs.nixlore.dev> <479140.rc2682764673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479140#discussion_r2682917807
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/k0/k0s/package.nix b/pkgs/by-name/k0/k0s/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  fetchurl,
> +  buildPackages,
> +  installShellFiles,
> +  testers,
> +}:
> +let
> +  inherit (stdenv.hostPlatform) system;
> +  throwSystem = throw "k0s has not been packaged for ${system} yet.";

Done
