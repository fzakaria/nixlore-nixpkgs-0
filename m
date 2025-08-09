From: "mushrowan" <mushrowan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qogir-cursors-recolored: init at 2023-10-03
Date: Sat, 09 Aug 2025 20:01:44 +0000
Message-ID: <432246.rc2264947713@nixpkgs.nixlore.dev>
In-Reply-To: <432246.rc2264708378@nixpkgs.nixlore.dev>
References: <432246@nixpkgs.nixlore.dev> <432246.rc2264708378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432246#discussion_r2264947713
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qo/qogir-cursors-recolored/package.nix b/pkgs/by-name/qo/qogir-cursors-recolored/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +  draculaColorVariants ? [ ],
> +  gruvboxColorVariants ? [ ],
> +  originalColorVariants ? [ ],
> +}:
> +
> +let
> +  pname = "qogir";
> +  version = "2024-10-03";

i actually typo'd here and gave the pname incorrectly, which i've fixed now.
have fixed the version too.
