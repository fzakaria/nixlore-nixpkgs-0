From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/isponsorblocktv: init module
Date: Sun, 08 Nov 2026 12:27:53 +0000
Message-ID: <543034.rc4506204253@nixpkgs.nixlore.dev>
In-Reply-To: <543034.rc4506109550@nixpkgs.nixlore.dev>
References: <543034@nixpkgs.nixlore.dev> <543034.rc4506109550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543034#discussion_r4506204253
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/isponsorblocktv.nix b/nixos/modules/services/networking/isponsorblocktv.nix
> @@ -0,0 +1,140 @@
> [...]
> +  lib,
> +  ...
> +}:
> +let
> +  cfg = config.services.networking.isponsorblocktv;
> +  systemd-run = lib.getExe' pkgs.systemd "systemd-run";
> +  isponsorblocktv-pkg = lib.getExe cfg.package;
> +  isponsorblocktv-setup = ''

good idea :) I added some doc in the 26.11 release notes and the module itself
