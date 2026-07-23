From: "66HEX" <66HEX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frame-media-converter: init at 0.31.1
Date: Thu, 23 Jul 2026 19:31:09 +0000
Message-ID: <541119.rc3640841400@nixpkgs.nixlore.dev>
In-Reply-To: <541119.rc3626720845@nixpkgs.nixlore.dev>
References: <541119@nixpkgs.nixlore.dev> <541119.rc3626720845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541119#discussion_r3640841400
X-GitHub-Login: 66HEX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frame-media-converter/package.nix b/pkgs/by-name/fr/frame-media-converter/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    "--package"
> +    "frame-app"
> +  ];
> +  cargoTestFlags = [
> +    "--package"
> +    "frame-app"
> +  ];
> +

Fixed
