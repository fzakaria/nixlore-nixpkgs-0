From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitfocus-companion: 4.3.4 -> 5.0.5
Date: Tue, 08 Sep 2026 07:48:52 +0000
Message-ID: <560954.rc3955546239@nixpkgs.nixlore.dev>
In-Reply-To: <560954.patch.73714887c90c@nixpkgs.nixlore.dev>
References: <560954@nixpkgs.nixlore.dev> <560954.patch.73714887c90c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560954#discussion_r3955546239
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitfocus-companion/package.nix b/pkgs/by-name/bi/bitfocus-companion/package.nix
> @@ -42,7 +41,7 @@ in
>  
>  stdenv.mkDerivation rec {
>    pname = "bitfocus-companion";
> -  version = "4.3.4";
> +  version = "5.0.5";

~There are some breaking changes which we should link to in `doc/release-notes/rl-2611.section.md`: https://github.com/bitfocus/companion/releases/tag/v5.0.0#:~:text=The%20dedicated%20Elgato%20plugin%20server%20has%20been%20removed~

Never mind, this package was not released in 26.05
