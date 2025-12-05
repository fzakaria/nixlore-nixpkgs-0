From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pulseaudio: add tcp.{port,openFirewall} options
Date: Fri, 05 Dec 2025 10:05:48 +0000
Message-ID: <466504.rc2592111613@nixpkgs.nixlore.dev>
In-Reply-To: <466504.rc2589476693@nixpkgs.nixlore.dev>
References: <466504@nixpkgs.nixlore.dev> <466504.rc2589476693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466504#discussion_r2592111613
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/pulseaudio.nix b/nixos/modules/services/audio/pulseaudio.nix
> @@ -205,6 +206,19 @@ in
>        # TODO: enable by default?
>        tcp = {
>          enable = lib.mkEnableOption "tcp streaming support";
> +        openFirewall = lib.mkEnableOption "Open firewall for the specified port";
> +
> +        port = lib.mkOption {
> +          type = lib.types.port;

Thanks.
