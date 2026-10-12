From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lerobot: 0.6.0 -> 0.6.1
Date: Mon, 12 Oct 2026 20:51:09 +0000
Message-ID: <573305.rc4252212125@nixpkgs.nixlore.dev>
In-Reply-To: <573305.patch.11c6ef31f958@nixpkgs.nixlore.dev>
References: <573305@nixpkgs.nixlore.dev> <573305.patch.11c6ef31f958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573305#discussion_r4252212125
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/draccus/default.nix b/pkgs/development/python-modules/draccus/default.nix
> @@ -15,30 +14,22 @@
> [...]
> +  __structuredAttrs = true;
>  
> -  # No (recent) tags on GitHub
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-uC4sICcDCuGg8QVRUSX5FOBQwHZqtRjfOgVgoH0Q3ck=";
> +  src = fetchFromGitHub {
> +    owner = "dlwh";

This redirects to `marin-community`?
