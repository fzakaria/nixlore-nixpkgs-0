From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] anytype: add custom update script
Date: Tue, 09 Sep 2025 07:48:16 +0000
Message-ID: <441095.rc2332349809@nixpkgs.nixlore.dev>
In-Reply-To: <441095.rc2330113552@nixpkgs.nixlore.dev>
References: <441095@nixpkgs.nixlore.dev> <441095.rc2330113552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441095#discussion_r2332349809
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
> @@ -62,7 +58,7 @@ buildNpmPackage {
>      cp -r ${anytype-heart}/lib dist/
>      cp -r ${anytype-heart}/bin/anytypeHelper dist/
>  
> -    for lang in ${locales}/locales/*; do
> +    for lang in $locales/locales/*; do

Aha, now I see. Thank you for the explanation.
