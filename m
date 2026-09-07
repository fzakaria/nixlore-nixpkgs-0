From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sub-batch: 1.0.1 -> 2.0.2
Date: Mon, 07 Sep 2026 10:32:25 +0000
Message-ID: <560792.rc3948847249@nixpkgs.nixlore.dev>
In-Reply-To: <560792.patch.aed87e556cc0@nixpkgs.nixlore.dev>
References: <560792@nixpkgs.nixlore.dev> <560792.patch.aed87e556cc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560792#discussion_r3948847249
X-GitHub-Login: erictapen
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

Could you add a changelog attribute and also put https://github.com/kl/sub-batch/blob/v2.0.2/CHANGELOG into the commit message?
