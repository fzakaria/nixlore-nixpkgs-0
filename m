From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {twitter-color-emoji,noto-fonts-color-emoji}: Enable `strictDeps`, Fix cross
Date: Mon, 18 Aug 2025 00:22:35 +0000
Message-ID: <434587.rc2281082885@nixpkgs.nixlore.dev>
In-Reply-To: <434587.patch.371eef69fe2a@nixpkgs.nixlore.dev>
References: <434587@nixpkgs.nixlore.dev> <434587.patch.371eef69fe2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434587#discussion_r2281082885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tw/twitter-color-emoji/package.nix b/pkgs/by-name/tw/twitter-color-emoji/package.nix
> @@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [
>      cairo

Shouldn't this be in buildInputs?
