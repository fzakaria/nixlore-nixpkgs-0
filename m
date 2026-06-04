From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlx-cli: 0.8.6 -> 0.9.0
Date: Thu, 04 Jun 2026 14:09:12 +0000
Message-ID: <525891.rc3356591629@nixpkgs.nixlore.dev>
In-Reply-To: <525891.patch.9ae143e8b59b@nixpkgs.nixlore.dev>
References: <525891@nixpkgs.nixlore.dev> <525891.patch.9ae143e8b59b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525891#discussion_r3356591629
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlx-cli/package.nix b/pkgs/by-name/sq/sqlx-cli/package.nix
> @@ -66,7 +64,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    meta = {
>      description = "CLI for managing databases, migrations, and enabling offline mode with `sqlx::query!()` and friends";
> -    homepage = "https://github.com/launchbadge/sqlx";
> +    homepage = "https://github.com/transact-rs/sqlx";

Not blocker, but `changelog` is also worth adding (pointing to `CHANGELOG.md` on the specific tag).
