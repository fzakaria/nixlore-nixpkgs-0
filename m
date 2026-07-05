From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various: inherit missing meta attributes
Date: Sun, 05 Jul 2026 14:34:23 +0000
Message-ID: <513814.rc3525068102@nixpkgs.nixlore.dev>
In-Reply-To: <513814.rc3145612945@nixpkgs.nixlore.dev>
References: <513814@nixpkgs.nixlore.dev> <513814.rc3145612945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513814#discussion_r3525068102
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/meson/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/meson/default.nix
> @@ -6,5 +6,16 @@
> [...]
> +      homepage
> +      description
> +      mainProgram
> +      longDescription
> +      license
> +      platforms
> +      ;
> +    maintainers = with lib.maintainers; [ vcunat ];

True!
Opened https://github.com/NixOS/nixpkgs/pull/538683.
