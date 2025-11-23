From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] knot-resolver{,-manager}_6: init at 6.0.16 and nixos/knot-resolver: init
Date: Sun, 23 Nov 2025 10:03:36 +0000
Message-ID: <463467.rc2553950828@nixpkgs.nixlore.dev>
In-Reply-To: <463467.rc2553927487@nixpkgs.nixlore.dev>
References: <463467@nixpkgs.nixlore.dev> <463467.rc2553927487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463467#discussion_r2553950828
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/knot-resolver.nix b/nixos/modules/services/networking/knot-resolver.nix
> @@ -0,0 +1,175 @@
> [...]
> +      path = [ (lib.getBin cfg.package) ];
> +      stopIfChanged = false;
> +      reloadTriggers = [
> +        configFile
> +      ];
> +      serviceConfig = {
> +        Type = "notify";
> +        TimeOutStartSec = "600s";

No idea why you can't push to this branch, I also cannot change that. Anyway, I changed this settings.
