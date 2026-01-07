From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: juce_recommended_lto_flags -> ffat-lto-objects
Date: Wed, 07 Jan 2026 12:09:19 +0000
Message-ID: <477589.rc2668187626@nixpkgs.nixlore.dev>
In-Reply-To: <477589.patch.ee5b3e0592de@nixpkgs.nixlore.dev>
References: <477589@nixpkgs.nixlore.dev> <477589.patch.ee5b3e0592de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477589#discussion_r2668187626
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proteus/package.nix b/pkgs/by-name/pr/proteus/package.nix
> @@ -50,7 +50,13 @@ stdenv.mkDerivation rec {
>    env.NIX_CFLAGS_COMPILE = toString [
>      # Support JACK output in the standalone application:
>      "-DJUCE_JACK"
> -    # Accommodate -flto:

@doronbehar @orivej  I originally got the flag idea and the comment from this package, so I changed the comment here as well.
