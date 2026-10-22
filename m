From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rauthy: 0.36.2 -> 0.37.1
Date: Thu, 22 Oct 2026 21:36:59 +0000
Message-ID: <562580.rc4353797969@nixpkgs.nixlore.dev>
In-Reply-To: <562580.patch.43f4b34b4150@nixpkgs.nixlore.dev>
References: <562580@nixpkgs.nixlore.dev> <562580.patch.43f4b34b4150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562580#discussion_r4353797969
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
> @@ -66,7 +78,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      mainProgram = "rauthy";
>      description = "Single Sign-On Identity & Access Management via OpenID Connect, OAuth 2.0 and PAM";
>      homepage = "https://github.com/sebadob/rauthy";
> -    changelog = "https://github.com/sebadob/rauthy/blob/${finalAttrs.src.tag}/CHANGELOG.md";

Don't change this. `tag` is preferred when we are dealing with git tags.
