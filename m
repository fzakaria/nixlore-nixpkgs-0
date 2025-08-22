From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Move all stdenv lookups out of mkDerivation
Date: Fri, 22 Aug 2025 15:49:44 +0000
Message-ID: <431756.rc2294096246@nixpkgs.nixlore.dev>
In-Reply-To: <431756.rc2270577382@nixpkgs.nixlore.dev>
References: <431756@nixpkgs.nixlore.dev> <431756.rc2270577382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431756#discussion_r2294096246
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -544,9 +600,14 @@ let
>              # This parameter is sometimes a string, sometimes null, and sometimes a list, yuck

I'd prefer to remove it in this PR, since we're mutating `configureFlags` so much. I leave that preference in your hands.
