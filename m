From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yrba: init at 2.4.0
Date: Fri, 08 May 2026 18:17:36 +0000
Message-ID: <518130.rc3210551468@nixpkgs.nixlore.dev>
In-Reply-To: <518130.patch.a68970f7f4dd@nixpkgs.nixlore.dev>
References: <518130@nixpkgs.nixlore.dev> <518130.patch.a68970f7f4dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518130#discussion_r3210551468
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yr/yrba/package.nix b/pkgs/by-name/yr/yrba/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "yrba";
> +  version = "2.4.0";
> +  src = fetchFromGitHub {
> +      owner = "lilith-roth";
> +      repo = "yrba";
> +      tag = "v${version}";
> +      hash = "sha256-yYPctHtAdRiSPJaYyZHcYTB76wpc2z7xBO5fCTRtBxs=";

polish with nixfmt (`nix-shell --run "treefmt pkgs/by-name/yr/yrba/package.nix"`)
