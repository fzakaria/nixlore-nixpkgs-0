From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typr: init at 1.0.1.20
Date: Wed, 24 Sep 2025 13:03:32 +0000
Message-ID: <444295.rc2375727731@nixpkgs.nixlore.dev>
In-Reply-To: <444295.patch.1981a619ae76@nixpkgs.nixlore.dev>
References: <444295@nixpkgs.nixlore.dev> <444295.patch.1981a619ae76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444295#discussion_r2375727731
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typr/package.nix b/pkgs/by-name/ty/typr/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "typr";
> +  version = "1.0.1.20";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "DriftingOtter";
> +    repo = "Typr";
> +    rev = "ca2b1dd5d3796904cc83830d245ebe0978ed87c0";

merge commit for your PR
```suggestion
    rev = "edf97c7085ce2d07c6e23d83b06026cbdc7d53ec";
```
