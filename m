From: "spacedentist" <spacedentist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: init at 3.7.5
Date: Sat, 13 Dec 2025 08:58:40 +0000
Message-ID: <470084.rc2616184558@nixpkgs.nixlore.dev>
In-Reply-To: <470084.rc2615388652@nixpkgs.nixlore.dev>
References: <470084@nixpkgs.nixlore.dev> <470084.rc2615388652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470084#discussion_r2616184558
X-GitHub-Login: spacedentist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-shell/package.nix b/pkgs/by-name/no/noctalia-shell/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "noctalia-shell";
> +  version = "3.6.2";
> +  src = fetchurl {
> +    name = "noctalia-shell-v${version}.tar.gz";
> +    url = "https://github.com/noctalia-dev/noctalia-shell/archive/refs/tags/v${version}.tar.gz";
> +    hash = "sha256-TCzpzF1GTHFQPUtha6Jo82roJcTgpUCWXiO7pPF+doQ=";
> +  };

I wanted to fetch the tarball so I can selectively extract files from it. See below.
