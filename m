From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vecstore: init at 0.1.0-unstable-2026-09-01
Date: Wed, 01 Jul 2026 09:40:48 +0000
Message-ID: <454087.rc3504830411@nixpkgs.nixlore.dev>
In-Reply-To: <454087.patch.d3a89ecd8ef7@nixpkgs.nixlore.dev>
References: <454087@nixpkgs.nixlore.dev> <454087.patch.d3a89ecd8ef7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454087#discussion_r3504830411
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vecstore/package.nix b/pkgs/by-name/ve/vecstore/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "PhilipJohnBasile";
> +    repo = "vecstore";
> +    rev = "v${version}";
> +    hash = "sha256-REPLACE_WITH_ACTUAL_HASH";
> +  };
> +
> +  cargoHash = "sha256-REPLACE_WITH_ACTUAL_CARGO_HASH";

You need to replace these with the right hash.
