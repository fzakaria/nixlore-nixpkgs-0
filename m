From: "Gabgobie" <Gabgobie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `proton-pass-cli`: Update license
Date: Wed, 22 Jul 2026 19:32:10 +0000
Message-ID: <544324.rc3633219970@nixpkgs.nixlore.dev>
In-Reply-To: <544324.rc3626676241@nixpkgs.nixlore.dev>
References: <544324@nixpkgs.nixlore.dev> <544324.rc3626676241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544324#discussion_r3633219970
X-GitHub-Login: Gabgobie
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

@GraysonTinker I applied your suggestion locally and made a note about it in the extended commit message. I think using the web accept would have triggered the invalid commit message CI/conflicted with contributing guidelines about one commit per logical unit.
