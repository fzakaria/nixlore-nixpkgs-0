From: "thomas-zahner" <thomas-zahner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lychee: 0.21.0 -> 0.22.0-unstable-2025-12-05
Date: Mon, 02 Feb 2026 09:41:17 +0000
Message-ID: <468140.rc2753434074@nixpkgs.nixlore.dev>
In-Reply-To: <468140.rc2753348063@nixpkgs.nixlore.dev>
References: <468140@nixpkgs.nixlore.dev> <468140.rc2753348063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468140#discussion_r2753434074
X-GitHub-Login: thomas-zahner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lychee/package.nix b/pkgs/by-name/ly/lychee/package.nix
> @@ -17,12 +17,13 @@ let
>  in
>  rustPlatform.buildRustPackage rec {
>    pname = "lychee";
> -  version = "0.21.0";
> +  version = "0.22.0";

Hmm, like what could I call it? `lychee-v0.23.0-rc1` even though it's basically 0.22.0 with one small fix specifically for nix? :sweat_smile: 

I intend to soon (this week ideally) release a new lychee version anyways, so I might just update this PR to `lychee-v0.23.0` then.
