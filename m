From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piliplus: init at 1.1.4.1
Date: Wed, 27 Aug 2025 14:39:19 +0000
Message-ID: <436676.rc2304153521@nixpkgs.nixlore.dev>
In-Reply-To: <436676.rc2303804699@nixpkgs.nixlore.dev>
References: <436676@nixpkgs.nixlore.dev> <436676.rc2303804699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436676#discussion_r2304153521
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piliplus/package.nix b/pkgs/by-name/pi/piliplus/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    inherit version;
> +
> +    src = fetchFromGitHub {
> +      owner = "bggRGjQaUbCoE";
> +      repo = "PiliPlus";
> +      inherit rev;
> +      hash = "sha256-ia+qN3Oa8R7ZPN/IETedESv1+cSXKQOo158is0m/JJM=";
> +    };

I think this resolves @RossComputerGuy's objections about reproducibility while also preserving the actual commit hash.
