From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedink: add macOS app bundles
Date: Fri, 04 Sep 2026 23:21:52 +0000
Message-ID: <522055.rc3938522994@nixpkgs.nixlore.dev>
In-Reply-To: <522055.rc3937884433@nixpkgs.nixlore.dev>
References: <522055@nixpkgs.nixlore.dev> <522055.rc3937884433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522055#discussion_r3938522994
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedink/package.nix b/pkgs/by-name/fr/freedink/package.nix
> @@ -42,74 +33,93 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    passthru = {

Is there a future where this is a fmt rule? Have been told otherwise many times
