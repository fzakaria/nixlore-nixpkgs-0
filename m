From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Fri, 01 Aug 2025 18:24:16 +0000
Message-ID: <430180.rc2248592765@nixpkgs.nixlore.dev>
In-Reply-To: <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2248592765
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/click/package.nix b/pkgs/by-name/cl/click/package.nix
> @@ -25,7 +25,7 @@ rustPlatform.buildRustPackage rec {
>    buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ openssl ];
>  
>    meta = with lib; {
> -    description = ''The "Command Line Interactive Controller for Kubernetes"'';
> +    description = ''"Command Line Interactive Controller for Kubernetes'';

huh? why not removing double apostrophes instead?
