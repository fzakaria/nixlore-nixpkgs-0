From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: add meta.changelog
Date: Thu, 14 May 2026 22:01:05 +0000
Message-ID: <520112.rc3244533736@nixpkgs.nixlore.dev>
In-Reply-To: <520112.r4293740871@nixpkgs.nixlore.dev>
References: <520112@nixpkgs.nixlore.dev> <520112.r4293740871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520112#discussion_r3244533736
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skhd/package.nix b/pkgs/by-name/sk/skhd/package.nix
> @@ -34,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      description = "Simple hotkey daemon for macOS";
>      homepage = "https://github.com/koekeishiya/skhd";
> +    changelog = "https://github.com/koekeishiya/skhd/releases/tag/v${finalAttrs.version}";

This url does not seems to point to a relevant changelog, it does not provide information about the release changes:

https://github.com/user-attachments/assets/6b71ff14-d716-4855-ac85-9b07d5bebcbc
