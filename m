From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-bib: init at 0.5.2
Date: Fri, 15 May 2026 10:18:16 +0000
Message-ID: <505562.rc3247483469@nixpkgs.nixlore.dev>
In-Reply-To: <505562.rc3207437363@nixpkgs.nixlore.dev>
References: <505562@nixpkgs.nixlore.dev> <505562.rc3207437363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505562#discussion_r3247483469
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-bib/package.nix b/pkgs/by-name/md/mdbook-bib/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  rustPlatform,
> +  pkg-config,
> +  openssl,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "mdbook-bib";
> +  version = "0.5.2";

For all packages, yes
