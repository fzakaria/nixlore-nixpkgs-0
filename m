From: "gusahlg" <gusahlg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gharial: init at 0.2.1
Date: Sat, 30 May 2026 04:14:00 +0000
Message-ID: <525676.rc3328037267@nixpkgs.nixlore.dev>
In-Reply-To: <525676.rc3326726553@nixpkgs.nixlore.dev>
References: <525676@nixpkgs.nixlore.dev> <525676.rc3326726553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525676#discussion_r3328037267
X-GitHub-Login: gusahlg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gharial/package.nix b/pkgs/by-name/gh/gharial/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "gharial";
> +  version = "0.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "gusahlg";
> +    repo = "gharial";
> +    rev = "v${version}";

Done! Thanks for pointing it out.
