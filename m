From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: add meta.changelog
Date: Thu, 14 May 2026 22:54:35 +0000
Message-ID: <520112.rc3244762585@nixpkgs.nixlore.dev>
In-Reply-To: <520112.rc3244533736@nixpkgs.nixlore.dev>
References: <520112@nixpkgs.nixlore.dev> <520112.rc3244533736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520112#discussion_r3244762585
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skhd/package.nix b/pkgs/by-name/sk/skhd/package.nix
> @@ -34,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      description = "Simple hotkey daemon for macOS";
>      homepage = "https://github.com/koekeishiya/skhd";
> +    changelog = "https://github.com/koekeishiya/skhd/releases/tag/v${finalAttrs.version}";

yeah, that one was a dud... also doesn't get any real updates anymore so probably wouldn't benefit anything.
