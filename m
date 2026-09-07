From: "KangaZero" <KangaZero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sub-batch: 1.0.1 -> 2.0.2
Date: Mon, 07 Sep 2026 11:08:37 +0000
Message-ID: <560792.rc3949120183@nixpkgs.nixlore.dev>
In-Reply-To: <560792.rc3948847249@nixpkgs.nixlore.dev>
References: <560792@nixpkgs.nixlore.dev> <560792.rc3948847249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560792#discussion_r3949120183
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

Oh yeah sure I will add myself as a maintainer.  And also add in the changelog attr & commit msg
