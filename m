From: "Compile-Time" <Compile-Time@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxbox: init at 3.0.1
Date: Wed, 04 Mar 2026 17:28:02 +0000
Message-ID: <490382.rc2885107727@nixpkgs.nixlore.dev>
In-Reply-To: <490382.rc2881079774@nixpkgs.nixlore.dev>
References: <490382@nixpkgs.nixlore.dev> <490382.rc2881079774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490382#discussion_r2885107727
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

I'll reach out to upstream to ask for a new release. If I change this to the `v3.0.1` tag, then the `versionCheckHook` will fail because the main binary does not have a version flag before the 67e38741d commit.
