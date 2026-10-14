From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] somewm, nixos/somewm: init
Date: Wed, 14 Oct 2026 14:29:36 +0000
Message-ID: <573086.rc4272110340@nixpkgs.nixlore.dev>
In-Reply-To: <573086.patch.feee2486dc03@nixpkgs.nixlore.dev>
References: <573086@nixpkgs.nixlore.dev> <573086.patch.feee2486dc03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573086#discussion_r4272110340
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/somewm/package.nix b/pkgs/by-name/so/somewm/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +  passthru = {
> +    providedSessions = [ "somewm" ];
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "AwesomeWM ported to Wayland";

I don’t get the feeling this is a port? Can we take the description  from the changelog

Wayland compositor with an AwesomeWM-compatible Lua API
