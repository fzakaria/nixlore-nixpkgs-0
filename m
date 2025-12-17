From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sudo-rs: 0.2.10 -> 0.2.11
Date: Wed, 17 Dec 2025 00:01:42 +0000
Message-ID: <471468.rc2625142130@nixpkgs.nixlore.dev>
In-Reply-To: <471468.patch.7ceda7d52283@nixpkgs.nixlore.dev>
References: <471468@nixpkgs.nixlore.dev> <471468.patch.7ceda7d52283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471468#discussion_r2625142130
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sudo-rs/package.nix b/pkgs/by-name/su/sudo-rs/package.nix
> @@ -80,11 +82,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    '';
>  
>    passthru = {
> -    updateScript = nix-update-script {
> -      extraArgs = [
> -        "--version-regex=^v([0-9]+\\.[0-9]+\\.[0-9])$"
> -      ];

I see no problematic releases in their history, so removed this instead of fixing.
