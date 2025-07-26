From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/php: update composer parameters and variable expansion
Date: Sat, 26 Jul 2025 17:51:52 +0000
Message-ID: <428443.rc2233122458@nixpkgs.nixlore.dev>
In-Reply-To: <428443.rc2232999586@nixpkgs.nixlore.dev>
References: <428443@nixpkgs.nixlore.dev> <428443.rc2232999586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428443#discussion_r2233122458
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh b/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh
> @@ -35,9 +32,9 @@ composerVendorConfigureHook() {
>        --no-interaction \
>        --no-progress \
>        --optimize-autoloader \
> -      "${composerNoDev}" \
> -      "${composerNoPlugins}" \
> -      "${composerNoScripts}" \
> +      ${composerNoDev:+$composerNoDev} \

I updated it again, let me know if this is better.
