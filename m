From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meshtasticd: build from source, nixos/meshtastic: init
Date: Thu, 18 Dec 2025 14:39:41 +0000
Message-ID: <466509.rc2631357632@nixpkgs.nixlore.dev>
In-Reply-To: <466509.rc2607427521@nixpkgs.nixlore.dev>
References: <466509@nixpkgs.nixlore.dev> <466509.rc2607427521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466509#discussion_r2631357632
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meshtastic-web/package.nix b/pkgs/by-name/me/meshtastic-web/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  fetchurl,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "meshtastic-web";
> +  version = "2.6.7";
> +
> +  src = fetchurl {
> +    url = "https://github.com/meshtastic/web/releases/download/v${finalAttrs.version}/build.tar";

I opened a PR at https://github.com/NixOS/nixpkgs/pull/471080 and I contacted the developers team about this and here's the outcome:

https://github.com/user-attachments/assets/f8023ce3-5e45-4ce5-bb49-e373b11da99d

Is it something that might help you going through this?
