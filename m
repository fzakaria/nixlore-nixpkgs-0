From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surrealist: 3.2.4 -> 3.6.1
Date: Sat, 25 Oct 2025 01:21:40 +0000
Message-ID: <439262.rc2462327859@nixpkgs.nixlore.dev>
In-Reply-To: <439262.patch.51d4e80ba38e@nixpkgs.nixlore.dev>
References: <439262@nixpkgs.nixlore.dev> <439262.patch.51d4e80ba38e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439262#discussion_r2462327859
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
> @@ -116,12 +150,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    meta = with lib; {
>      description = "Visual management of your SurrealDB database";
>      homepage = "https://surrealdb.com/surrealist";
>      license = licenses.mit;
>      mainProgram = "surrealist";
>      maintainers = with maintainers; [ frankp ];
>      platforms = platforms.linux;
> +    badPlatforms = platforms.darwin;

This isn't necessary since `platforms` doesn't include Darwin.
