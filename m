From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flclash: 0.8.90 -> 0.8.91
Date: Fri, 19 Dec 2025 02:42:07 +0000
Message-ID: <470096.rc2633381020@nixpkgs.nixlore.dev>
In-Reply-To: <470096.rc2629554349@nixpkgs.nixlore.dev>
References: <470096@nixpkgs.nixlore.dev> <470096.rc2629554349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470096#discussion_r2633381020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flclash/package.nix b/pkgs/by-name/fl/flclash/package.nix
> @@ -12,21 +12,20 @@
> [...]
> -      });
> +  version = "0.8.91";
> +
> +  src = fetchFromGitHub {
> +    owner = "chen08209";
> +    repo = "FlClash";
> +    tag = "v${version}";
> +    preFetch = ''

Not using overrideAttrs is actually an improvment. Also not always is tha majority code correct.
