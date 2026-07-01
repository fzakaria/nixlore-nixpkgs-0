From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Wed, 01 Jul 2026 06:14:00 +0000
Message-ID: <442904.rc3503650202@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r3503650202
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
> @@ -0,0 +1,759 @@
> [...]
> +      null;
> +
> +  stateDir = "/var/lib/portmaster";
> +  runtimeDir = "${stateDir}/runtime";
> +  logsDir = "${stateDir}/logs";
> +  configDir = "${stateDir}/config";
> +  usrLibDir = "/usr/lib/portmaster";
> +  packageLibDir = "${cfg.package}/lib/portmaster";

not sure how many of these are configurable, but at least `stateDir` should
