From: "ehrenschwan-gh" <ehrenschwan-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argonaut: init at 2.14.1
Date: Wed, 21 Jan 2026 18:11:00 +0000
Message-ID: <474068.rc2713767057@nixpkgs.nixlore.dev>
In-Reply-To: <474068.rc2713653687@nixpkgs.nixlore.dev>
References: <474068@nixpkgs.nixlore.dev> <474068.rc2713653687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474068#discussion_r2713767057
X-GitHub-Login: ehrenschwan-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argonaut/package.nix b/pkgs/by-name/ar/argonaut/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "argonaut";
> +  version = "2.10.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "darksworm";
> +    repo = "argonaut";
> +    rev = "v${finalAttrs.version}";

Thanks for the suggestion!
