From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Add services.nextcloud.settings.mail_* options
Date: Tue, 11 Nov 2025 11:38:58 +0000
Message-ID: <460529.rc2513918937@nixpkgs.nixlore.dev>
In-Reply-To: <460529.rc2513883260@nixpkgs.nixlore.dev>
References: <460529@nixpkgs.nixlore.dev> <460529.rc2513883260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460529#discussion_r2513918937
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -956,6 +971,142 @@ in
> [...]
> +          mail_smtppassword = lib.mkOption {
> +            type = lib.types.str;
> +            default = "";
> +            description = ''
> +              Do not use this option, use `mail_smtppasswordFile` instead to avoid putting the password into the world-readable nix store.
> +            '';
> +          };
> +          mail_smtppasswordFile = lib.mkOption {

Yes I just had a look at that PR and I think it makes sense to utilize that :+1:
