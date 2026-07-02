From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: follow some GitHub redirects for `fetchFromGitHub`
Date: Thu, 02 Jul 2026 18:31:05 +0000
Message-ID: <537889.rc3515339890@nixpkgs.nixlore.dev>
In-Reply-To: <537889.patch.cb300c3c71cf@nixpkgs.nixlore.dev>
References: <537889@nixpkgs.nixlore.dev> <537889.patch.cb300c3c71cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537889#discussion_r3515339890
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/digitalbitbox/package.nix b/pkgs/by-name/di/digitalbitbox/package.nix
> @@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
>    version = "3.0.0";
>  
>    src = fetchFromGitHub {
> -    owner = "digitalbitbox";
> +    owner = "BitBoxSwiss";
>      repo = "dbb-app";
>      tag = "v${finalAttrs.version}";

Archived in 2020 😅
