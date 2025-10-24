From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.domain-name: 0.4.1 -> 0.5.0
Date: Fri, 24 Oct 2025 15:06:12 +0000
Message-ID: <455216.rc2460948758@nixpkgs.nixlore.dev>
In-Reply-To: <455216.rc2460603857@nixpkgs.nixlore.dev>
References: <455216@nixpkgs.nixlore.dev> <455216.rc2460603857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455216#discussion_r2460948758
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/domain-name/default.nix b/pkgs/development/ocaml-modules/domain-name/default.nix
> @@ -2,30 +2,31 @@
> [...]
>    pname = "domain-name";
> -  version = "0.4.1";
> -
> -  src = fetchurl {
> -    url = "https://github.com/hannesm/domain-name/releases/download/v${version}/domain-name-${version}.tbz";
> -    sha256 = "sha256-Hboy81p81cyBh9IeLMIaC2Z6ZFRHoO7+V6/jyiW8RWY=";
> -  };
> +  version = "0.5.0";

reverted (https://github.com/NixOS/nixpkgs/pull/455179#discussion_r2460901330)
