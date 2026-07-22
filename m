From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `proton-pass-cli`: Update license
Date: Wed, 22 Jul 2026 07:40:13 +0000
Message-ID: <544324.rc3628380798@nixpkgs.nixlore.dev>
In-Reply-To: <544324.rc3626676241@nixpkgs.nixlore.dev>
References: <544324@nixpkgs.nixlore.dev> <544324.rc3626676241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544324#discussion_r3628380798
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
> @@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      description = "Command-line interface for managing your Proton Pass vaults, items, and secrets";
>      homepage = "https://github.com/protonpass/pass-cli";
> -    license = lib.licenses.unfree;
> +    license = lib.licenses.gpl3Only;

thanks for pointing that out.
