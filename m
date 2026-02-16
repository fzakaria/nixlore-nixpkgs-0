From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] entire: init at 0.4.4
Date: Mon, 16 Feb 2026 11:15:04 +0000
Message-ID: <490977.rc2811900393@nixpkgs.nixlore.dev>
In-Reply-To: <490977.rc2811388072@nixpkgs.nixlore.dev>
References: <490977@nixpkgs.nixlore.dev> <490977.rc2811388072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490977#discussion_r2811900393
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/entire-cli/package.nix b/pkgs/by-name/en/entire-cli/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "entireio";
> +    repo = "cli";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-Vg0ktRsLooLBqixTyWtAwOnt7lO6RMNcnrOAwtE6U78=";
> +  };
> +
> +  vendorHash = lib.fakeHash;

Fix with https://github.com/NixOS/nixpkgs/pull/490977/changes/c0fc0ec4a345c1b5fd63dbde5e03d126d6b251a4.
