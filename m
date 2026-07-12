From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-se: 0.1.4 -> 0.2.1
Date: Sun, 12 Jul 2026 21:20:07 +0000
Message-ID: <539100.rc3567145094@nixpkgs.nixlore.dev>
In-Reply-To: <539100.patch.9518dc43b437@nixpkgs.nixlore.dev>
References: <539100@nixpkgs.nixlore.dev> <539100.patch.9518dc43b437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539100#discussion_r3567145094
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-se/package.nix b/pkgs/by-name/ag/age-plugin-se/package.nix
> @@ -36,14 +38,13 @@ stdenv.mkDerivation (finalAttrs: {
>        swift-crypto = fetchFromGitHub {
>          owner = "apple";
>          repo = "swift-crypto";
> -        # FIXME: Update to a newer version once https://github.com/NixOS/nixpkgs/issues/343210 is fixed
> -        # This is the last version to support swift tools 5.8 which is newest version supported by nixpkgs:
> -        # https://github.com/apple/swift-crypto/commit/35703579f63c2518fc929a1ce49805ba6134137c
> +        # Keep the direct swift-crypto dependency local instead of letting SwiftPM fetch it.

Not sure why you removed the old comment, it carried useful links and explanation of the context of this override.
