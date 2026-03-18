From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stax: init at v0.25.1
Date: Wed, 18 Mar 2026 21:02:33 +0000
Message-ID: <496630.rc2956240315@nixpkgs.nixlore.dev>
In-Reply-To: <496630.patch.3c89e4efb877@nixpkgs.nixlore.dev>
References: <496630@nixpkgs.nixlore.dev> <496630.patch.3c89e4efb877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496630#discussion_r2956240315
X-GitHub-Login: Sigmanificient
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

I dont understand this comment!
