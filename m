From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxbox: init at 3.0.1
Date: Sun, 08 Mar 2026 16:46:34 +0000
Message-ID: <490382.rc2902106671@nixpkgs.nixlore.dev>
In-Reply-To: <490382.rc2881079774@nixpkgs.nixlore.dev>
References: <490382@nixpkgs.nixlore.dev> <490382.rc2881079774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490382#discussion_r2902106671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxbox/package.nix b/pkgs/by-name/tu/tuxbox/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "tuxbox";
> +  version = "3.0.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "AndyCappDev";
> +    repo = "tuxbox";
> +    rev = "67e38741d1951267902cdb0583e7708a19571aa0";

Nice, we can drop that patch with the next release again
