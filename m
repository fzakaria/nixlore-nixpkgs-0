From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rembg: 2.0.69 -> 2.0.72
Date: Mon, 12 Jan 2026 17:02:45 +0000
Message-ID: <478840.rc2683133460@nixpkgs.nixlore.dev>
In-Reply-To: <478840.rc2682884886@nixpkgs.nixlore.dev>
References: <478840@nixpkgs.nixlore.dev> <478840.rc2682884886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478840#discussion_r2683133460
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rembg/default.nix b/pkgs/development/python-modules/rembg/default.nix
> @@ -29,38 +28,51 @@
> [...]
> +    "scikit-image"
> +  ];
>    dependencies = [
>      jsonschema
>      numpy
> -    opencv-python-headless
>      onnxruntime
> +    # opencv-python-headless

Fixed.
