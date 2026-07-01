From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tack: init at 1.0.0; init module
Date: Wed, 01 Jul 2026 06:09:31 +0000
Message-ID: <533815.rc3503630837@nixpkgs.nixlore.dev>
In-Reply-To: <533815.patch.de643f257ba6@nixpkgs.nixlore.dev>
References: <533815@nixpkgs.nixlore.dev> <533815.patch.de643f257ba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533815#discussion_r3503630837
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tack/package.nix b/pkgs/by-name/ta/tack/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +buildRustPackage (finalAttrs: {
> +  pname = "tack";
> +  version = "1.0.0";
> +  src = fetchFromGitHub {
> +    owner = "manic-systems";
> +    repo = "tack";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-HOie9E1cVjloXbRt+Frz8ZalsU/sklhklBr2yHyclm8=";

There is a hash mismatch because of a force push to v1.0.0 (https://github.com/manic-systems/tack/compare/a834318b7fe7371fce1eaf9c309caeadf57cf9af...d61ffcb1ea96fe0bb4157aabc0ad9a337a376417).

The new hash is `sha256-KhJb0NWLhj8AkD8uWEbXt179YlFLemk0OgOltw4jEk8=`
