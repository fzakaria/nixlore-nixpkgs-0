From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] web-apps: init at 2.0.1
Date: Sat, 01 Nov 2025 15:53:00 +0000
Message-ID: <457517.rc2483774427@nixpkgs.nixlore.dev>
In-Reply-To: <457517.rc2483729049@nixpkgs.nixlore.dev>
References: <457517@nixpkgs.nixlore.dev> <457517.rc2483729049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457517#discussion_r2483774427
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/web-apps/package.nix b/pkgs/by-name/we/web-apps/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "web-apps";
> +  version = "2.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "cosmic-utils";
> +    repo = "web-apps";
> +    rev = "2.0.1";

I'll do it like this next time I write a derivation. Thank you for the feedback :)
