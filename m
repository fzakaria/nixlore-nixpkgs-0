From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rnsd: init
Date: Wed, 10 Jun 2026 15:40:39 +0000
Message-ID: <530406.rc3389612771@nixpkgs.nixlore.dev>
In-Reply-To: <530406.r4469357286@nixpkgs.nixlore.dev>
References: <530406@nixpkgs.nixlore.dev> <530406.r4469357286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530406#discussion_r3389612771
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rns.nix b/nixos/modules/services/networking/rns.nix
> @@ -0,0 +1,81 @@
> [...]
> +        type = lib.types.path;
> +        default = "/var/lib/rnsd";
> +        description = "Path for rnsd state directory.";
> +      };
> +
> +      configFile = lib.mkOption {
> +        type = lib.types.path;
> +        description = "Path to rnsd configuration file. This file will be copied to the dataDir on service start.";

Maybe add a note about how users can get a list of config options via: `rnsd --exampleconfig`?
