From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: update changelogs (trivial cases)
Date: Thu, 30 Apr 2026 02:13:08 +0000
Message-ID: <514568.rc3165269816@nixpkgs.nixlore.dev>
In-Reply-To: <514568.patch.6076ccd4baba@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev> <514568.patch.6076ccd4baba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568#discussion_r3165269816
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixi/package.nix b/pkgs/by-name/pi/pixi/package.nix
> @@ -65,7 +65,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    meta = {
>      description = "Package management made easy";
>      homepage = "https://pixi.sh/";
> -    changelog = "https://pixi.sh/latest/CHANGELOG";
> +    changelog = "https://pixi.prefix.dev/latest/CHANGELOG/";

This one need to be extracted bc `homepage` changed
