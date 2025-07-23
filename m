From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.logs-syslog: init at 0.5.0
Date: Wed, 23 Jul 2025 19:32:43 +0000
Message-ID: <427704.rc2226465407@nixpkgs.nixlore.dev>
In-Reply-To: <427704.patch.7d94188b08ef@nixpkgs.nixlore.dev>
References: <427704@nixpkgs.nixlore.dev> <427704.patch.7d94188b08ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427704#discussion_r2226465407
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/logs-syslog/default.nix b/pkgs/development/ocaml-modules/logs-syslog/default.nix
> @@ -0,0 +1,31 @@
> +{
> +  lib,
> +  fetchurl,
> +  buildDunePackage,
> +  logs,
> +  syslog-message,
> +  ptime,
> +  version ? "0.5.0",

why not use let in or rec? This seems unorthodox
