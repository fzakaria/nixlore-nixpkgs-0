From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blackmagic-desktop-video,linuxPackages.decklink: 16.3 -> 16.6, unbreak
Date: Wed, 02 Dec 2026 22:30:58 +0000
Message-ID: <581261.rc4777037255@nixpkgs.nixlore.dev>
In-Reply-To: <581261.patch.96f5a4002c0a@nixpkgs.nixlore.dev>
References: <581261@nixpkgs.nixlore.dev> <581261.patch.96f5a4002c0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581261#discussion_r4777037255
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blackmagic-desktop-video/package.nix b/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
> @@ -16,8 +16,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    version = "16.3";
>  
> +  nativeBuildInputs = [
> +    patchelf
> +  ];
> +
>    buildInputs = [
> -    autoPatchelfHook

You are sure this is not just fixed by moving this to nativeBuildInputs?
