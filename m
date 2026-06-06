From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balatro: rename conflicting src attribute
Date: Sat, 06 Jun 2026 14:26:43 +0000
Message-ID: <528116.rc3367529396@nixpkgs.nixlore.dev>
In-Reply-To: <528116.rc3367471626@nixpkgs.nixlore.dev>
References: <528116@nixpkgs.nixlore.dev> <528116.rc3367471626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528116#discussion_r3367529396
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
> @@ -20,11 +20,11 @@ stdenv.mkDerivation (finalAttrs: {
>    version = "1.0.1o";
>  
>    src =

This doesn't make sense as it's not possible* to provide a new arg (`src` here) as an arg to a function with explicitly specified formal.

Hence we don't even need to check for `src` at all here.

*without really arcane chicanery that the average `.override` user would not have heard of
