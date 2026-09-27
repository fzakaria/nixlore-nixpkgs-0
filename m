From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/yopass: init service
Date: Sun, 27 Sep 2026 14:54:39 +0000
Message-ID: <557242.rc4115795033@nixpkgs.nixlore.dev>
In-Reply-To: <557242.patch.9fa3149cdf99@nixpkgs.nixlore.dev>
References: <557242@nixpkgs.nixlore.dev> <557242.patch.9fa3149cdf99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557242#discussion_r4115795033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/yopass.nix b/nixos/modules/services/web-apps/yopass.nix
> @@ -0,0 +1,480 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.yopass = {
> +      description = "Yopass - Share secrets securely";
> +      documentation = [ "https://github.com/jhaals/yopass" ];
> +      wantedBy = [ "multi-user.target" ];
> +      # memcached.service is always that exact unit name in nixpkgs, so
> +      # it's safe to order after unconditionally when used. redis has no
> +      # equivalent default here -- see database.redis's description.

```suggestion
```
