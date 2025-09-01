From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angrr: init at 0.1.1
Date: Mon, 01 Sep 2025 14:20:49 +0000
Message-ID: <439121.rc2314098246@nixpkgs.nixlore.dev>
In-Reply-To: <439121.rc2313915641@nixpkgs.nixlore.dev>
References: <439121@nixpkgs.nixlore.dev> <439121.rc2313915641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439121#discussion_r2314098246
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/angrr.nix b/nixos/modules/services/misc/angrr.nix
> @@ -0,0 +1,128 @@
> [...]
> +        services.angrr.enableNixGcIntegration = lib.mkDefault config.nix.gc.automatic;
> +      }
> +
> +      {
> +        systemd.services.angrr = {
> +          description = "Auto Nix GC Roots Retention";
> +          script = ''
> +            ${cfg.package}/bin/angrr run \

Thank you for reviewing!

Applied these three suggestions and force pushed in <https://github.com/NixOS/nixpkgs/compare/700b2c75baa57f94e585801dd200b75363671e4e..1b0478e165bfbbc666e4cd60124be35db3881798>.
