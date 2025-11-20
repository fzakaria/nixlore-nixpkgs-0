From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-image-renderer: 4.0.14 -> 5.0.10
Date: Thu, 20 Nov 2025 08:53:20 +0000
Message-ID: <461983.rc2544931870@nixpkgs.nixlore.dev>
In-Reply-To: <461983.rc2543884015@nixpkgs.nixlore.dev>
References: <461983@nixpkgs.nixlore.dev> <461983.rc2543884015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461983#discussion_r2544931870
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana-image-renderer.nix b/nixos/modules/services/monitoring/grafana-image-renderer.nix
> @@ -2,97 +2,178 @@
> [...]
>  }:
>  let
>    cfg = config.services.grafana-image-renderer;
>  
> -  format = pkgs.formats.json { };
> -
> -  configFile = format.generate "grafana-image-renderer-config.json" cfg.settings;
> +  format = {

Yes. I'd much rather have somebody else implement this ;)
