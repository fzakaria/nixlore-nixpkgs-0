From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add services.nextcloud.imaginary.enable option
Date: Mon, 10 Nov 2025 12:29:34 +0000
Message-ID: <460300.rc2510362488@nixpkgs.nixlore.dev>
In-Reply-To: <460300.r3442982192@nixpkgs.nixlore.dev>
References: <460300@nixpkgs.nixlore.dev> <460300.r3442982192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460300#discussion_r2510362488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-imaginary.nix b/nixos/modules/services/web-apps/nextcloud-imaginary.nix
> @@ -0,0 +1,34 @@
> [...]
> +      imaginary = {
> +        enable = true;
> +        # add -return-size flag recommend by Nextcloud
> +        # https://github.com/h2non/imaginary/pull/382
> +        settings.return-size = true;
> +      };
> +
> +      nextcloud.settings = {

```suggestion
      # https://docs.nextcloud.com/server/latest/admin_manual/installation/server_tuning.html#previews
      nextcloud.settings = {
```
