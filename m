From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defmt-print: init at 1.1.0
Date: Thu, 20 Aug 2026 12:20:15 +0000
Message-ID: <552394.rc3821480989@nixpkgs.nixlore.dev>
In-Reply-To: <552394.rc3813443322@nixpkgs.nixlore.dev>
References: <552394@nixpkgs.nixlore.dev> <552394.rc3813443322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552394#discussion_r3821480989
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/defmt-print/package.nix b/pkgs/by-name/de/defmt-print/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "defmt-print";
> +  version = "1.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "knurling-rs";
> +    repo = "defmt";
> +    rev = "defmt-v${finalAttrs.version}";

Thanks! Fixed now.
