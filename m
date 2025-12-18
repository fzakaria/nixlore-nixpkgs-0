From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flclash: 0.8.90 -> 0.8.91
Date: Thu, 18 Dec 2025 05:54:08 +0000
Message-ID: <470096.rc2629668081@nixpkgs.nixlore.dev>
In-Reply-To: <470096.rc2629554349@nixpkgs.nixlore.dev>
References: <470096@nixpkgs.nixlore.dev> <470096.rc2629554349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470096#discussion_r2629668081
X-GitHub-Login: kyehn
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

It seems to no longer be effective
