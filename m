From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frame-media-converter: init at 0.31.1
Date: Wed, 22 Jul 2026 01:07:42 +0000
Message-ID: <541119.rc3626720845@nixpkgs.nixlore.dev>
In-Reply-To: <541119.patch.4d4f52ab65fa@nixpkgs.nixlore.dev>
References: <541119@nixpkgs.nixlore.dev> <541119.patch.4d4f52ab65fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541119#discussion_r3626720845
X-GitHub-Login: hatch01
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

Nitpick, but this could be moved into one let to avoid code duplication (depending on what you feel it is better)
