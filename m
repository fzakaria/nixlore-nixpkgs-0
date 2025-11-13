From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: misc fixes for new default standalone build
Date: Thu, 13 Nov 2025 15:11:22 +0000
Message-ID: <461265.rc2523842383@nixpkgs.nixlore.dev>
In-Reply-To: <461265.patch.ed6956e23fe9@nixpkgs.nixlore.dev>
References: <461265@nixpkgs.nixlore.dev> <461265.patch.ed6956e23fe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461265#discussion_r2523842383
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
> @@ -338,37 +368,8 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstallCheck
>    '';
>  
> -  postInstall = ''

We should keep patching these as long as they're in the output. And for the same reason as upstream (migration/upgrades) we probably want to keep them in the output for now.
