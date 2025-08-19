From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Tue, 19 Aug 2025 18:16:54 +0000
Message-ID: <430490.rc2285989118@nixpkgs.nixlore.dev>
In-Reply-To: <430490.rc2285419467@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev> <430490.rc2285419467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#discussion_r2285989118
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/service.nix b/pkgs/development/interpreters/php/service.nix
> @@ -0,0 +1,186 @@
> [...]
> +      error_log = "syslog";
> +      daemonize = false;
> +    };
> +
> +    process.argv = [
> +      "${cfg.package}/bin/php-fpm"
> +      "-y"
> +      configFile

- https://github.com/NixOS/nixpkgs/pull/435060
