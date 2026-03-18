From: "henrikvtcodes" <henrikvtcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stax: init at v0.25.1
Date: Wed, 18 Mar 2026 23:23:16 +0000
Message-ID: <496630.rc2956801601@nixpkgs.nixlore.dev>
In-Reply-To: <496630.rc2956240315@nixpkgs.nixlore.dev>
References: <496630@nixpkgs.nixlore.dev> <496630.rc2956240315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496630#discussion_r2956801601
X-GitHub-Login: henrikvtcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stax/package.nix b/pkgs/by-name/st/stax/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  perl,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "stax";
> +  # also update version of the vim plugin in
> +  # pkgs/applications/editors/vim/plugins/overrides.nix
> +  # the version can be found in flake.nix of the source code

My bad, I based my package code off another Rust package and forgot to remove that.
