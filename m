From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: use typed CLI arguments
Date: Fri, 10 Apr 2026 08:46:30 +0000
Message-ID: <508503.rc3063156987@nixpkgs.nixlore.dev>
In-Reply-To: <508503@nixpkgs.nixlore.dev>
References: <508503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508503#discussion_r3063156987
X-GitHub-Login: thiagokokada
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

I think all those methods related to typing should be moved to their own file. Let's keep `utils` lean.
