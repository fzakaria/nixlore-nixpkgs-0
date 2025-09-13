From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] homepage-dashboard: add unixtools.ping to PATH
Date: Sat, 13 Sep 2025 09:04:10 +0000
Message-ID: <442572.rc2346163703@nixpkgs.nixlore.dev>
In-Reply-To: <442572.rc2346160263@nixpkgs.nixlore.dev>
References: <442572@nixpkgs.nixlore.dev> <442572.rc2346160263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442572#discussion_r2346163703
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/homepage-dashboard.nix b/nixos/modules/services/misc/homepage-dashboard.nix
> @@ -241,6 +241,11 @@ in
>          HOMEPAGE_ALLOWED_HOSTS = cfg.allowedHosts;
>        };
>  
> +      path = with pkgs; [
> +        # for `ping` property on services
> +        unixtools.ping

Ight, `unixtools.ping` is a real attrpath. The title should include `unixtools.ping` or `ping from iputils` tho
