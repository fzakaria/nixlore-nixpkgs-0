From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: experimental 2.1.12 -> 2.1.20, add arm64
Date: Sat, 19 Sep 2026 22:10:16 +0000
Message-ID: <564727.rc4054939748@nixpkgs.nixlore.dev>
In-Reply-To: <564727.patch.ed429d3b904c@nixpkgs.nixlore.dev>
References: <564727@nixpkgs.nixlore.dev> <564727.patch.ed429d3b904c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564727#discussion_r4054939748
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/factorio/versions.json b/pkgs/by-name/fa/factorio/versions.json
> @@ -1,24 +1,64 @@
> [...]
>          "candidateHashFilenames": [
> -          "factorio_linux_2.1.12.tar.xz"
> +          "factorio_linux64_2.1.19.tar.xz"
>          ],
> -        "name": "factorio_alpha_x64-2.1.12.tar.xz",
> +        "name": "factorio_alpha_x64-2.1.19.tar.xz",
>          "needsAuth": true,
> -        "sha256": "551765f1c0b3d7500cdfd86f6ee9811d081341f23326ee07d6cb8b649d890b0e",

The update script needs to be fixed to calculate the hash
