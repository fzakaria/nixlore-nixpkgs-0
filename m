From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Mon, 12 Jan 2026 00:02:54 +0000
Message-ID: <475728.rc2680562224@nixpkgs.nixlore.dev>
In-Reply-To: <475728.rc2659186749@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.rc2659186749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2680562224
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +  gobject-introspection,
> +}:
> +
> +let
> +  libptrscanBinary = fetchzip {
> +    url = "https://github.com/kekeimiku/PointerSearcher-X/releases/download/v0.7.4-dylib/libptrscan_pince-x86_64-unknown-linux-gnu.tar.gz";
> +    hash = "sha256-aCfqWNRNbxTw0EhZmqJXCO8WsO6DxjR4CzPOVnrUnvQ=";
> +  };

Lets mark it accordingly and leave it for the next PR to build from source.
