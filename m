From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: experimental 2.1.12 -> 2.1.20, add arm64
Date: Tue, 22 Sep 2026 16:08:13 +0000
Message-ID: <564727.rc4073767973@nixpkgs.nixlore.dev>
In-Reply-To: <564727.patch.ed429d3b904c@nixpkgs.nixlore.dev>
References: <564727@nixpkgs.nixlore.dev> <564727.patch.ed429d3b904c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564727#discussion_r4073767973
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/factorio/update.py b/pkgs/by-name/fa/factorio/update.py
> @@ -59,27 +81,53 @@ class ReleaseChannel:
> [...]
>  SYSTEMS = [
> -    System(nix_name="x86_64-linux", url_name="linux64", tar_name="x64"),
> +    System(
> +        nix_name="x86_64-linux",
> +        url_name="linux64",
> +        tar_name="x64",
> +        file_name="linux",
> +        min_ver=Version("1.1.86")

Trailing commas, please
