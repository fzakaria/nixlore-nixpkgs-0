From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fluffychat: 2.9.4 -> 2.11.1
Date: Sat, 24 Oct 2026 09:40:55 +0000
Message-ID: <575985.rc4366738285@nixpkgs.nixlore.dev>
In-Reply-To: <575985.patch.d034dd2cb172@nixpkgs.nixlore.dev>
References: <575985@nixpkgs.nixlore.dev> <575985.patch.d034dd2cb172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575985#discussion_r4366738285
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/default.nix b/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +          aarch64-linux = "linux-arm64";
> +        }
> +        .${stdenvNoCC.hostPlatform.system} or (throw ''
> +          Package 'flutter_webrtc' is not supported on ${stdenvNoCC.hostPlatform} platforms.
> +        '');
> +
> +      url = "https://github.com/webrtc-sdk/libwebrtc/releases/download/${info.version}/libwebrtc-${arch}-release.zip";
> +      sha256 = info.hashes.${arch};

use hash
