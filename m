From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/reaction: init
Date: Sat, 13 Dec 2025 14:21:58 +0000
Message-ID: <468019.rc2616334577@nixpkgs.nixlore.dev>
In-Reply-To: <468019.patch.3e6e83db9a9d@nixpkgs.nixlore.dev>
References: <468019@nixpkgs.nixlore.dev> <468019.patch.3e6e83db9a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468019#discussion_r2616334577
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reaction/package.nix b/pkgs/by-name/re/reaction/package.nix
> @@ -41,6 +39,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        --bash $releaseDir/reaction.bash \
>        --fish $releaseDir/reaction.fish \
>        --zsh $releaseDir/_reaction
> +    mkdir -p $out/share/examples
> +    install -Dm444 config/example* config/README.md $out/share/examples

Great idea, thanks!
