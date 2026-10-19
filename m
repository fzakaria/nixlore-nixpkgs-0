From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fceux: 2.6.6-unstable-2026-05-30 -> 2.7.0
Date: Mon, 19 Oct 2026 17:44:54 +0000
Message-ID: <572743.rc4316960570@nixpkgs.nixlore.dev>
In-Reply-To: <572743.rc4247448762@nixpkgs.nixlore.dev>
References: <572743@nixpkgs.nixlore.dev> <572743.rc4247448762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572743#discussion_r4316960570
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fceux/package.nix b/pkgs/by-name/fc/fceux/package.nix
> @@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      homepage = "http://www.fceux.com";
>      description = "Nintendo Entertainment System (NES) Emulator";
> -    changelog = "https://github.com/TASEmulators/fceux/blob/${finalAttrs.src.rev}/changelog.txt";
> +    changelog = "https://github.com/TASEmulators/fceux/releases";

Ideally, the changelog should be for the specific version
But since **we are likely to switch back to commits pretty soon**, let's forget this
