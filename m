From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various: inherit missing meta attributes
Date: Mon, 27 Apr 2026 07:43:24 +0000
Message-ID: <513814.rc3145626481@nixpkgs.nixlore.dev>
In-Reply-To: <513814.rc3145612945@nixpkgs.nixlore.dev>
References: <513814@nixpkgs.nixlore.dev> <513814.rc3145612945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513814#discussion_r3145626481
X-GitHub-Login: vcunat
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

I'd say that even the descriptions get slightly misleading in this case, but whatever.
