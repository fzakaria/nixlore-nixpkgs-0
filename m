From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_3_3: 3.3.9 -> 3.3.10
Date: Wed, 29 Oct 2025 18:45:04 +0000
Message-ID: <456793.rc2474738195@nixpkgs.nixlore.dev>
In-Reply-To: <456793.patch.066aa4808d01@nixpkgs.nixlore.dev>
References: <456793@nixpkgs.nixlore.dev> <456793.patch.066aa4808d01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456793#discussion_r2474738195
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -196,7 +196,7 @@ let
>                # anything and fixes cross compilation.
>                ./dont-refer-to-build-dir.patch
>              ]
> -            ++ ops (lib.versionOlder ver.majMin "3.4") [
> +            ++ ops (lib.versionOlder ver.majMinTiny "3.3.10") [

This can be dropped now, since it won’t apply to any packaged version.
