From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: improve IPv6 support
Date: Thu, 11 Dec 2025 09:47:22 +0000
Message-ID: <469709.rc2609905530@nixpkgs.nixlore.dev>
In-Reply-To: <469709.rc2608400971@nixpkgs.nixlore.dev>
References: <469709@nixpkgs.nixlore.dev> <469709.rc2608400971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469709#discussion_r2609905530
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/utils.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/utils.py
> @@ -99,3 +100,22 @@ def format_row(row: Mapping[str, Any]) -> str:
> [...]
> +        if len(host_split) > 1:
> +          host = host_split[0] + "@" + host_fixed
> +        else:
> +          host = host_fixed
> +    except AddressValueError:
> +        host = host
> +
> +    return host

Thanks, fixed.
