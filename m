From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-se: 0.1.4 -> 0.2.1
Date: Fri, 31 Jul 2026 03:29:20 +0000
Message-ID: <539100.rc3687858710@nixpkgs.nixlore.dev>
In-Reply-To: <539100.patch.9518dc43b437@nixpkgs.nixlore.dev>
References: <539100@nixpkgs.nixlore.dev> <539100.patch.9518dc43b437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539100#discussion_r3687858710
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-se/package.nix b/pkgs/by-name/ag/age-plugin-se/package.nix
> @@ -36,16 +36,25 @@ stdenv.mkDerivation (finalAttrs: {
>        swift-crypto = fetchFromGitHub {
>          owner = "apple";
>          repo = "swift-crypto";
> -        # FIXME: Update to a newer version once https://github.com/NixOS/nixpkgs/issues/343210 is fixed
> -        # This is the last version to support swift tools 5.8 which is newest version supported by nixpkgs:
> +        # FIXME: Update to a newer version once https://github.com/NixOS/nixpkgs/issues/343210 is fixed.
> +        # This version still supports the Swift tools level usable with nixpkgs Swift:

the comment and the link are contradictory. Perhaps you wanted to link to a patch that adds the legacy make target? Honestly though, with your patch bumping the version without Swift 6 and proving that upstream supports 5.x, I don't think this comment should exist at all. So you can probably drop it altogether.
