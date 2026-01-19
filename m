From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luciole: init at 2026-01-19
Date: Mon, 19 Jan 2026 11:51:11 +0000
Message-ID: <479390.rc2704445087@nixpkgs.nixlore.dev>
In-Reply-To: <479390.patch.4646904ff42c@nixpkgs.nixlore.dev>
References: <479390@nixpkgs.nixlore.dev> <479390.patch.4646904ff42c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479390#discussion_r2704445087
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luciole/package.nix b/pkgs/by-name/lu/luciole/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  fetchzip,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "luciole";
> +  version = "1.0";
> +
> +  src = fetchzip {
> +    url = "https://luciole-vision.com/fonts/Luciole_webfonts.zip";

Any particular reason to prefer the webfonts Zip over the TTF-only Zip?
