From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcad: support darwin
Date: Fri, 11 Sep 2026 15:38:31 +0000
Message-ID: <561986.rc3990803533@nixpkgs.nixlore.dev>
In-Reply-To: <561986.patch.8c0f40d19ed7@nixpkgs.nixlore.dev>
References: <561986@nixpkgs.nixlore.dev> <561986.patch.8c0f40d19ed7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561986#discussion_r3990803533
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microcad/package.nix b/pkgs/by-name/mi/microcad/package.nix
> @@ -48,7 +48,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      license = lib.licenses.agpl3Plus;
>      mainProgram = "microcad";
>      donationPage = "https://opencollective.com/microcad/donate";
> -    platforms = [ "x86_64-linux" ];
> +    platforms = [ "x86_64-linux" ] ++ lib.platforms.darwin;

The package also works on `aarch64-linux`; let's revise this later.
