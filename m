From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: experimental 2.1.12 -> 2.1.20, add arm64
Date: Tue, 22 Sep 2026 16:08:37 +0000
Message-ID: <564727.rc4073772231@nixpkgs.nixlore.dev>
In-Reply-To: <564727.patch.ed429d3b904c@nixpkgs.nixlore.dev>
References: <564727@nixpkgs.nixlore.dev> <564727.patch.ed429d3b904c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564727#discussion_r4073772231
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/factorio/update.py b/pkgs/by-name/fa/factorio/update.py
> @@ -59,27 +81,53 @@ class ReleaseChannel:
> [...]
> +        ],
> +    ),
> +    ReleaseType(
> +        "demo",
> +        hash_filename_format=[
> +            "factorio-demo_{system.url_name}_{version}.tar.xz",
> +            "factorio-demo_{system.file_name}_{version}.tar.xz",
> +        ]

Trailing comma
