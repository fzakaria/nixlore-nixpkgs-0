From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `proton-pass-cli`: Update license
Date: Wed, 22 Jul 2026 00:54:34 +0000
Message-ID: <544324.rc3626676241@nixpkgs.nixlore.dev>
In-Reply-To: <544324.patch.2d74a92b3a7e@nixpkgs.nixlore.dev>
References: <544324@nixpkgs.nixlore.dev> <544324.patch.2d74a92b3a7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544324#discussion_r3626676241
X-GitHub-Login: GraysonTinker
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

```suggestion
    license = lib.licenses.gpl3Plus;
```
From the README: "...either version 3 of the License, or (at your option) any later version."
