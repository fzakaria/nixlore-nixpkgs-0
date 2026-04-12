From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: use typed CLI arguments
Date: Sun, 12 Apr 2026 09:01:45 +0000
Message-ID: <508503.rc3069242800@nixpkgs.nixlore.dev>
In-Reply-To: <508503.rc3063156987@nixpkgs.nixlore.dev>
References: <508503@nixpkgs.nixlore.dev> <508503.rc3063156987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508503#discussion_r3069242800
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/utils.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/utils.py
> @@ -99,3 +109,111 @@ def format_row(row: Mapping[str, Any]) -> str:
>          result.append(format_row(row))
>  
>      return "\n".join(result)
> +
> +
> +def try_assign(

Good idea and it keeps the logic organized.
