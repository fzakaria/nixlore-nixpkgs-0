From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ejabberd:_26.02_=E2=86=92_26.04?=
Date: Wed, 08 Apr 2026 08:20:03 +0000
Message-ID: <504293.rc3050051146@nixpkgs.nixlore.dev>
In-Reply-To: <504293.rc3040848294@nixpkgs.nixlore.dev>
References: <504293@nixpkgs.nixlore.dev> <504293.rc3040848294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504293#discussion_r3050051146
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
> @@ -166,13 +176,41 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    hash = "sha256-M38niXEW++SPAvqQ2cqEd23+w7lBDO5EPgu/QRdYbXo=";
>    };
> 
> +  patches = [
> +    (fetchpatch2 {
> +      # Makes Bootstrap optional, drops jQuery
> +      # https://github.com/processone/ejabberd/pull/4558
> +      url = "https://patch-diff.githubusercontent.com/raw/processone/ejabberd/pull/4558.patch";

I think the consensus is that this release isn’t going to be merged at all since that patch isn’t in the version.
