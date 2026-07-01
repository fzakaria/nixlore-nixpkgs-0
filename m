From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/labgrid/exporter: init
Date: Wed, 01 Jul 2026 15:43:55 +0000
Message-ID: <528949.rc3507284255@nixpkgs.nixlore.dev>
In-Reply-To: <528949.patch.f557457883f6@nixpkgs.nixlore.dev>
References: <528949@nixpkgs.nixlore.dev> <528949.patch.f557457883f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528949#discussion_r3507284255
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/labgrid/exporter.nix b/nixos/modules/services/development/labgrid/exporter.nix
> @@ -0,0 +1,198 @@
> [...]
> +        message = "The options services.labgrid.exporter.hostname and services.labgrid.exporter.useFQDN are mutually exclusive.";
> +      }
> +    ];
> +
> +    environment.etc."labgrid/exporter/resources.yml".text = resourcesConfigFile;
> +
> +    systemd.tmpfiles = {
> +      rules = [

Please use the new settings option for tmpfiles.
