From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edmarketconnector: add dependencies for plugins and add way of adding custom dependencies via an override
Date: Mon, 08 Jun 2026 11:03:52 +0000
Message-ID: <506770.rc3372680680@nixpkgs.nixlore.dev>
In-Reply-To: <506770.rc3368253624@nixpkgs.nixlore.dev>
References: <506770@nixpkgs.nixlore.dev> <506770.rc3368253624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506770#discussion_r3372680680
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edmarketconnector/package.nix b/pkgs/by-name/ed/edmarketconnector/package.nix
> @@ -35,6 +26,41 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      # EDMCHotkeys
> +      python3.pkgs.xlib
> +      python3.pkgs.six
> +      # KeyD cant run via just the package, to use this plugin set "services.keyd.enable" to true in your NixOS config
> +
> +      # EDMCModernOverlay
> +      rsync
> +      curlFull

No good reason, i was probably tired and didnt think about it.

Will change it to just curl 👍🏻
