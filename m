From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.logs-syslog: init at 0.5.0
Date: Thu, 24 Jul 2025 13:44:50 +0000
Message-ID: <427704.rc2228570122@nixpkgs.nixlore.dev>
In-Reply-To: <427704.rc2226465407@nixpkgs.nixlore.dev>
References: <427704@nixpkgs.nixlore.dev> <427704.rc2226465407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427704#discussion_r2228570122
X-GitHub-Login: vbgl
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

This is more convenient to override.
