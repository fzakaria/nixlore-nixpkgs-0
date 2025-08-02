From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Sat, 02 Aug 2025 20:32:53 +0000
Message-ID: <430180.rc2249386733@nixpkgs.nixlore.dev>
In-Reply-To: <430180.rc2249268103@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.rc2249268103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2249386733
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/carl/package.nix b/pkgs/by-name/ca/carl/package.nix
> @@ -20,7 +20,7 @@ rustPlatform.buildRustPackage rec {
>    cargoHash = "sha256-kzHMjrLCiiMLMTSozKq5jMWq3rGb+xsXhZoOuod7qGE=";
>  
>    meta = {
> -    description = "cal(1) with more features and written in rust";
> +    description = "'cal' with more features and written in rust";

Should I revert until we standardize this? I think commands should be put in quotes.
