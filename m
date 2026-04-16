From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus-exporters: add socketOpts and use for node-exporter & postfix-exporter
Date: Thu, 16 Apr 2026 19:18:45 +0000
Message-ID: <510391.rc3095769871@nixpkgs.nixlore.dev>
In-Reply-To: <510391.patch.2737d7833673@nixpkgs.nixlore.dev>
References: <510391@nixpkgs.nixlore.dev> <510391.patch.2737d7833673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510391#discussion_r3095769871
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
> @@ -36,10 +36,15 @@ let
>    #   - extraOpts   (types.attrs): extra configuration options to
>    #                                configure the exporter with, which
>    #                                are appended to the default options
> +  #   - socketOpts  (types.attrs): optional config that is merged with

exporters.md needs updating.
