From: "KangaZero" <KangaZero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sub-batch: 1.0.1 -> 2.0.2
Date: Mon, 07 Sep 2026 11:23:04 +0000
Message-ID: <560792.rc3949239808@nixpkgs.nixlore.dev>
In-Reply-To: <560792.rc3948847249@nixpkgs.nixlore.dev>
References: <560792@nixpkgs.nixlore.dev> <560792.rc3948847249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560792#discussion_r3949239808
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sub-batch/package.nix b/pkgs/by-name/su/sub-batch/package.nix
> @@ -3,20 +3,30 @@
> [...]
> +    "--skip=can_run_alass_on_sub_file"
> +    "--skip=can_show_confirm_without_panicking"
> +  ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
>  
>    meta = {

With this I can finally be in the maintainers list !! Been waiting forever with this PR https://github.com/NixOS/nixpkgs/pull/542050
