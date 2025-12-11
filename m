From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: improve IPv6 support
Date: Thu, 11 Dec 2025 10:07:41 +0000
Message-ID: <469709.rc2609974391@nixpkgs.nixlore.dev>
In-Reply-To: <469709.rc2608400035@nixpkgs.nixlore.dev>
References: <469709@nixpkgs.nixlore.dev> <469709.rc2608400035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469709#discussion_r2609974391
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

That looks better, thank you.
