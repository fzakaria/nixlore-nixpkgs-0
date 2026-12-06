From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sequoia-*: use OpenSSL backend for PQC support; sequoia-{wot,git,chameleon-gnupg}: update
Date: Sun, 06 Dec 2026 13:18:50 +0000
Message-ID: <598119.rc4816932998@nixpkgs.nixlore.dev>
In-Reply-To: <598119.patch.dea6a7525c33@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev> <598119.patch.dea6a7525c33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119#discussion_r4816932998
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-git/package.nix b/pkgs/by-name/se/sequoia-git/package.nix
> @@ -21,7 +23,7 @@ rustPlatform.buildRustPackage (final: {
>    src = fetchFromGitLab {
>      owner = "sequoia-pgp";
>      repo = "sequoia-git";
> -    rev = "v${final.version}";
> +    tag = "v${final.version}";

Split.
