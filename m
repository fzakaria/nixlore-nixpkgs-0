From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tokenspeed-{mla,triton}: init
Date: Sat, 06 Jun 2026 10:18:05 +0000
Message-ID: <527879.rc3367135369@nixpkgs.nixlore.dev>
In-Reply-To: <527879.patch.cf6aef351e3d@nixpkgs.nixlore.dev>
References: <527879@nixpkgs.nixlore.dev> <527879.patch.cf6aef351e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527879#discussion_r3367135369
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenspeed-mla/default.nix b/pkgs/development/python-modules/tokenspeed-mla/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  version = "0.1.5";
> +  pyproject = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "lightseekorg";
> +    repo = "tokenspeed";
> +    rev = "a39b3854dfd9b08a410028dbe5260eda08ef6b63";

When tags are not available, I encourage you to open an issue on the upstream repo.
https://github.com/lightseekorg/tokenspeed/issues/368
