From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gdm: update `gdm-greeter` user homes, add warning for pulseaudio
Date: Thu, 04 Jun 2026 20:51:48 +0000
Message-ID: <521789.rc3358830859@nixpkgs.nixlore.dev>
In-Reply-To: <521789.rc3348132651@nixpkgs.nixlore.dev>
References: <521789@nixpkgs.nixlore.dev> <521789.rc3348132651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521789#discussion_r3358830859
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
> @@ -200,6 +200,8 @@ in
>  
>    config = lib.mkIf cfg.enable {
>  
> +    warnings = lib.optional config.services.pulseaudio.enable "Support for Pulseaudio + gdm will be removed in NixOS 26.11";

What do you think @nekowinston ?
