From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_33: init
Date: Wed, 17 Dec 2025 04:32:04 +0000
Message-ID: <471463.rc2625559263@nixpkgs.nixlore.dev>
In-Reply-To: <471463.patch.959699cac37d@nixpkgs.nixlore.dev>
References: <471463@nixpkgs.nixlore.dev> <471463.patch.959699cac37d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471463#discussion_r2625559263
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -203,6 +203,20 @@ lib.makeExtensible (
> [...]
> +          owner = "NixOS";
> +          repo = "nix";
> +          tag = version;
> +          hash = "sha256-aVwmNDnTOYZZQbTy++rYS0NOGEu9Zwljg3+TXJmw4TE=";
> +        };
> +      };
> +
> +      nix_2_33 = addTests "nix_2_33" self.nixComponents_2_33.nix-everything;

i think something else should've changed because we no longer depend on the aws-sdk.
