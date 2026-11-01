From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Sun, 01 Nov 2026 18:08:54 +0000
Message-ID: <581583.rc4436769733@nixpkgs.nixlore.dev>
In-Reply-To: <581583.patch.dbfe89d7927c@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev> <581583.patch.dbfe89d7927c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#discussion_r4436769733
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsop/package.nix b/pkgs/by-name/rs/rsop/package.nix
> @@ -45,7 +45,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      ];
>      maintainers = with lib.maintainers; [ nikstur ];
>      mainProgram = "rsop";
> -    # last successful hydra build on darwin was in 2025
> -    broken = stdenv.hostPlatform.isDarwin;

Revert, please
