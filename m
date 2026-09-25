From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] grist-core: init at 1.7.19
Date: Fri, 25 Sep 2026 08:46:19 +0000
Message-ID: <566754.rc4102806583@nixpkgs.nixlore.dev>
In-Reply-To: <566754.r5315464686@nixpkgs.nixlore.dev>
References: <566754@nixpkgs.nixlore.dev> <566754.r5315464686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566754#discussion_r4102806583
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grist-core.nix b/nixos/modules/services/web-apps/grist-core.nix
> @@ -181,7 +181,7 @@ in
>          "GRIST_BOOT_KEY is world-readable in the Nix Store, you should remove it when your instance is configured or set it in the environment file as a secret.";
>  
>      services.grist = {
> -      package = lib.mkDefault pkgs.grist-core.override { enterpriseEdition = cfg.enableEnterprise; };
> +      package = lib.mkDefault (pkgs.grist-core.override { enterpriseEdition = cfg.enableEnterprise; });

Can you do this modification (adding parenthesis) in the previous commit instead (nixos/grist: init module)?
