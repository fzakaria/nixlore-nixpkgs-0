From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ropr: init at 0.2.26-unstable-2025-07-20
Date: Wed, 23 Jul 2025 19:47:35 +0000
Message-ID: <426551.rc2226493560@nixpkgs.nixlore.dev>
In-Reply-To: <426551.patch.797e0cdfd1a9@nixpkgs.nixlore.dev>
References: <426551@nixpkgs.nixlore.dev> <426551.patch.797e0cdfd1a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426551#discussion_r2226493560
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/ropr/package.nix b/pkgs/by-name/ro/ropr/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "Ben-Lichtman";
> +    repo = "ropr";
> +    rev = "ec3eb2d91d9b4a940a8013a079ead47d7eab6dac";
> +    hash = "sha256-iN6CSivyBe6Ibbl+oQ2wThbSyHTKne14XsilkMntnfE=";
> +  };
> +
> +  cargoHash = "sha256-4YEriANTAt1dx9bXhlHFN+kNLde+8BLocuhXdFG24xo=";
> +

add versionCheckHook, nix-update-script
