From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: use typed CLI arguments
Date: Sun, 12 Apr 2026 19:57:09 +0000
Message-ID: <508503.rc3070092161@nixpkgs.nixlore.dev>
In-Reply-To: <508503.rc3063156987@nixpkgs.nixlore.dev>
References: <508503@nixpkgs.nixlore.dev> <508503.rc3063156987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508503#discussion_r3070092161
X-GitHub-Login: limwa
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

I agree, I've moved them to `typing.py` and the corresponding tests to `test_typing.py`!
