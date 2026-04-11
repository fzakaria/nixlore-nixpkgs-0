From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] darwin: migrate source releases from `apple-sdk` to `darwin`
Date: Sat, 11 Apr 2026 15:25:26 +0000
Message-ID: <508474.rc3068208269@nixpkgs.nixlore.dev>
In-Reply-To: <508474.patch.f6f50b0979d0@nixpkgs.nixlore.dev>
References: <508474@nixpkgs.nixlore.dev> <508474.patch.f6f50b0979d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508474#discussion_r3068208269
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/package.nix b/pkgs/by-name/ap/apple-sdk/package.nix
> @@ -34,7 +34,7 @@ let
>        (callPackage ./common/add-core-symbolication.nix { })
>        (callPackage ./common/derivation-options.nix { })
>        (callPackage ./common/passthru-private-frameworks.nix { inherit sdkVersion; })
> -      (callPackage ./common/passthru-source-release-files.nix { inherit sdkVersion; })
> +      (callPackage ./common/passthru-source-release-files.nix { })

Ditto re: removing by 26.11.
