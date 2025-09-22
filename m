From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typr: init at 1.0.1.20
Date: Mon, 22 Sep 2025 16:23:20 +0000
Message-ID: <444295.rc2369273361@nixpkgs.nixlore.dev>
In-Reply-To: <444295.patch.1981a619ae76@nixpkgs.nixlore.dev>
References: <444295@nixpkgs.nixlore.dev> <444295.patch.1981a619ae76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444295#discussion_r2369273361
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typr/package.nix b/pkgs/by-name/ty/typr/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  rev = "ca2b1dd5d3796904cc83830d245ebe0978ed87c0";
> +  version = "1.0.1.20";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "DriftingOtter";
> +    repo = "Typr";
> +    rev = "${rev}";

don't overthink this
```suggestion
  version = "1.0.1.20";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "DriftingOtter";
    repo = "Typr";
    rev = "ca2b1dd5d3796904cc83830d245ebe0978ed87c0";
```
