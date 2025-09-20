From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: 202505 -> 202508
Date: Sat, 20 Sep 2025 15:03:03 +0000
Message-ID: <435889.rc2365672476@nixpkgs.nixlore.dev>
In-Reply-To: <435889.rc2325977241@nixpkgs.nixlore.dev>
References: <435889@nixpkgs.nixlore.dev> <435889.rc2325977241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435889#discussion_r2365672476
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
> @@ -53,12 +53,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -        hash = "sha256-u+niqwjuLV5tNPykW4xhb7PW2XvUmXhx5uvftG1UIbU=";
> -      })
> +      # # https://github.com/tianocore/edk2/pull/5658
> +      # (fetchpatch {
> +      #   name = "fix-cross-compilation-antlr-dlg.patch";
> +      #   url = "https://github.com/tianocore/edk2/commit/a34ff4a8f69a7b8a52b9b299153a8fac702c7df1.patch";
> +      #   hash = "sha256-u+niqwjuLV5tNPykW4xhb7PW2XvUmXhx5uvftG1UIbU=";
> +      # })

I just vendored and updated the patch which allowed cross to succeed. Seemed an easy and quick option.
