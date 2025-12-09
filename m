From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Tue, 09 Dec 2025 21:25:57 +0000
Message-ID: <453904.rc2604421863@nixpkgs.nixlore.dev>
In-Reply-To: <453904.rc2535637490@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.rc2535637490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2604421863
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -909,6 +909,84 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    { stdenvNoCC, my-deps }:
> +    {
> +      my-deno-package = stdenvNoCC.mkDerivation {
> +        name = "<name>";
> +        src = ./path/to/project/src;
> +        buildPhase = ''
> +          # copy the deps to the required location
> +          cp -r --no-preserve=mode ${my-deps.denoDeps}/* ./

should be done
