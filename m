From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxbox: init at 3.0.1
Date: Sun, 08 Mar 2026 00:35:50 +0000
Message-ID: <490382.rc2900886911@nixpkgs.nixlore.dev>
In-Reply-To: <490382.rc2881079774@nixpkgs.nixlore.dev>
References: <490382@nixpkgs.nixlore.dev> <490382.rc2881079774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490382#discussion_r2900886911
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

We don't need the versionCheckHook, we can omit that.

We want to use the tags to ship the software in that state, not a few commits after. That makes debugging with upstream a lot easier.
