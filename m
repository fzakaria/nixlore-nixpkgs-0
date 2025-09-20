From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] COSMIC Beta
Date: Sat, 20 Sep 2025 17:06:55 +0000
Message-ID: <440950.rc2365716458@nixpkgs.nixlore.dev>
In-Reply-To: <440950.patch.026d54041bab@nixpkgs.nixlore.dev>
References: <440950@nixpkgs.nixlore.dev> <440950.patch.026d54041bab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440950#discussion_r2365716458
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-edit/package.nix b/pkgs/by-name/co/cosmic-edit/package.nix
> @@ -3,40 +3,31 @@
> [...]
>    };
>  
> -  cargoHash = "sha256-qfPLDgGeYGSO0ZKJooXRK0NnTqzJ6zq6RhBpTTUusQY=";
> -
> -  # COSMIC applications now uses vergen for the About page
> -  # Update the COMMIT_DATE to match when the commit was made
> -  env.VERGEN_GIT_COMMIT_DATE = "2025-04-17";
> -  env.VERGEN_GIT_SHA = finalAttrs.src.tag;

While the `libcosmic-app-hook.sh` script does set `VERGEN_GIT_COMMIT_DATE`, I don't think that setting `VERGEN_GIT_SHA` is automated yet. Is it or am I being an idiot?
