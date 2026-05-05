From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: update changelog link
Date: Tue, 05 May 2026 20:14:18 +0000
Message-ID: <516994.rc3191291940@nixpkgs.nixlore.dev>
In-Reply-To: <516994.patch.1225bcbaa7cf@nixpkgs.nixlore.dev>
References: <516994@nixpkgs.nixlore.dev> <516994.patch.1225bcbaa7cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516994#discussion_r3191291940
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/gleam/package.nix b/pkgs/by-name/gl/gleam/package.nix
> @@ -78,7 +78,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      description = "Statically typed language for the Erlang VM";
>      mainProgram = "gleam";
>      homepage = "https://gleam.run/";
> -    changelog = "https://github.com/gleam-lang/gleam/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    changelog = "https://github.com/gleam-lang/gleam/blob/v${finalAttrs.version}/changelog/v${finalAttrs.version}.md";

this wouldn't work, it would be 

https://github.com/gleam-lang/gleam/blob/v1.16.0/changelog/v1.16.0.md

but you'd need

https://github.com/gleam-lang/gleam/blob/v1.16.0/changelog/v1.16.md
