From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mudlet: 4.17.2 -> 4.19.1
Date: Thu, 23 Oct 2025 17:57:54 +0000
Message-ID: <451846.rc2456485088@nixpkgs.nixlore.dev>
In-Reply-To: <451846.rc2456475755@nixpkgs.nixlore.dev>
References: <451846@nixpkgs.nixlore.dev> <451846.rc2456475755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451846#discussion_r2456485088
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
> @@ -105,6 +97,7 @@ stdenv.mkDerivation rec {
>    cmakeFlags = [
>      # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
>      "-DCMAKE_SKIP_BUILD_RPATH=ON"
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"

Here is the long explanation, if curious: https://github.com/NixOS/nixpkgs/issues/445447
