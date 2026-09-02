From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] espanso: 1.4.0 -> 1.4.1
Date: Wed, 02 Sep 2026 20:45:26 +0000
Message-ID: <559275.rc3918491436@nixpkgs.nixlore.dev>
In-Reply-To: <559275.patch.00d09c018568@nixpkgs.nixlore.dev>
References: <559275@nixpkgs.nixlore.dev> <559275.patch.00d09c018568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559275#discussion_r3918491436
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
> @@ -95,6 +96,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        substituteInPlace scripts/create_bundle.sh \
>          --replace-fail target/mac/ $out/Applications/ \
>          --replace-fail /bin/echo ${coreutils}/bin/echo
> +      patchShebangs scripts/create_bundle.sh

You're re-adding several lines here that were removed in 34f24a429e19037e66c92b923975f23550f37fb9 -- why?
