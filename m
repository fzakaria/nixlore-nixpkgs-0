From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] darwin.apple-source-releases: 15.2 -> 15.6
Date: Thu, 23 Oct 2025 15:45:07 +0000
Message-ID: <454402.rc2455692508@nixpkgs.nixlore.dev>
In-Reply-To: <454402.patch.f01a6b3deee6@nixpkgs.nixlore.dev>
References: <454402@nixpkgs.nixlore.dev> <454402.patch.f01a6b3deee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454402#discussion_r2455692508
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/dyld/package.nix b/pkgs/os-specific/darwin/apple-source-releases/dyld/package.nix
> @@ -144,13 +146,17 @@ mkAppleDerivation {
> [...]
>      # Remove unused header include (since the compat shims don’t provide it).
>      substituteInPlace other-tools/dsc_extractor.cpp \
>        --replace-fail '#include <CommonCrypto/CommonHMAC.h>' ""
> 
>      # Specify path to `dsc_extractor.bundle` for `dlopen`
>      substituteInPlace other-tools/dsc_extractor_bin.cpp \
>        --subst-var lib
> +

Accidental newline? (Non‐blocking and feel free to leave if intentional.)
