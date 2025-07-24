From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ropr: init at 0.2.26-unstable-2025-07-20
Date: Thu, 24 Jul 2025 04:16:11 +0000
Message-ID: <426551.rc2227289008@nixpkgs.nixlore.dev>
In-Reply-To: <426551.rc2226493560@nixpkgs.nixlore.dev>
References: <426551@nixpkgs.nixlore.dev> <426551.rc2226493560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426551#discussion_r2227289008
X-GitHub-Login: Feyorsh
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

Thanks for the suggestion to use `versionCheckHook`; it's tricky to check functionality in a cross platform way because it requires an x86(_64) binary, so it's good to have a sanity check in place.
