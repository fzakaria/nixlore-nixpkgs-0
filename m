From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update on 2026-04-15
Date: Wed, 15 Apr 2026 17:08:31 +0000
Message-ID: <510357.rc3088134644@nixpkgs.nixlore.dev>
In-Reply-To: <510357.patch.e6c4cf710334@nixpkgs.nixlore.dev>
References: <510357@nixpkgs.nixlore.dev> <510357.patch.e6c4cf710334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510357#discussion_r3088134644
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -13012,12 +13012,12 @@ final: prev: {
> [...]
> +    version = "0-unstable-2026-04-11";
>      src = fetchFromGitHub {
>        owner = "olimorris";
>        repo = "onedarkpro.nvim";
> -      rev = "dab7b623d48b50330c43234958c0ba2de9b501d5";
> -      hash = "sha256-55vCi5TZ5n2ZesTsiL1i/BL3GTR7PvHaH+QXLy2y/no=";
> +      rev = "f5fddfd5122fe00421e199151ae4fe8571a02898";
> +      hash = "sha256-14SzvqMvcYlyIyXHUzzrdrZE9GMeFT2rEulQTX9e2oQ=";

`onedarkpro-nvim`’s version prefix regressed from `2.28.0-unstable-...` to `0-unstable-...`. Unless upstream removed numeric tags entirely, this makes the version less informative and deviates from the prior (more precise) metadata. Please verify whether a numeric tag can still be used for the version prefix and restore it if possible.
