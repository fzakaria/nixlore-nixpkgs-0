From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: improve IPv6 support
Date: Wed, 10 Dec 2025 22:13:59 +0000
Message-ID: <469709.rc2608400035@nixpkgs.nixlore.dev>
In-Reply-To: <469709.patch.2af4e3982a10@nixpkgs.nixlore.dev>
References: <469709@nixpkgs.nixlore.dev> <469709.patch.2af4e3982a10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469709#discussion_r2608400035
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
> @@ -112,7 +113,7 @@ def run_wrapper(
>              "ssh",
>              *remote.opts,
>              *SSH_DEFAULT_OPTS,
> -            remote.host,
> +            fix_ipv6(remote.host),

This should go here instead: https://github.com/NixOS/nixpkgs/blob/6f313d8e9be4d7db523962ecc3ce97c951bacb1f/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py#L35-L50
