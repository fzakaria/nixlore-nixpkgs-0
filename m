From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cling: 1.0 -> 1.2
Date: Wed, 03 Sep 2025 05:45:03 +0000
Message-ID: <439741.rc2317822243@nixpkgs.nixlore.dev>
In-Reply-To: <439741.rc2317469308@nixpkgs.nixlore.dev>
References: <439741@nixpkgs.nixlore.dev> <439741.rc2317469308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439741#discussion_r2317822243
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cling/package.nix b/pkgs/by-name/cl/cling/package.nix
> @@ -34,41 +34,41 @@
> [...]
> +    src = fetchFromGitHub {
>        owner = "root-project";
> -      repo = "cling";
> -      rev = "v${version}";
> -      sha256 = "sha256-Ye8EINzt+dyNvUIRydACXzb/xEPLm0YSkz08Xxw3xp4=";
> +      repo = "llvm-project";
> +      # cling-llvm18 branch
> +      rev = "156e947058a46ecc1785f98aa9abb8cbfaa45aa7";

Okay, done
