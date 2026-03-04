From: "Compile-Time" <Compile-Time@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxbox: init at 3.0.1
Date: Wed, 04 Mar 2026 18:41:22 +0000
Message-ID: <490382.rc2885442340@nixpkgs.nixlore.dev>
In-Reply-To: <490382.rc2881079774@nixpkgs.nixlore.dev>
References: <490382@nixpkgs.nixlore.dev> <490382.rc2881079774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490382#discussion_r2885442340
X-GitHub-Login: Compile-Time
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

Hi @SuperSandro2000, is it necessary to switch this from a revision to a git tag? I assume that the automatic package updates will not work if this is not a tag?

Would it be possible to adopt the package with a revision for now and change it to a release tag in the future? Upstream does not create a release for every change.
