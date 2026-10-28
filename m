From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fluffychat: 2.9.4 -> 2.11.1
Date: Wed, 28 Oct 2026 01:21:38 +0000
Message-ID: <575985.rc4395982368@nixpkgs.nixlore.dev>
In-Reply-To: <575985.rc4380844026@nixpkgs.nixlore.dev>
References: <575985@nixpkgs.nixlore.dev> <575985.rc4380844026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575985#discussion_r4395982368
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/default.nix b/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/default.nix
> @@ -21,10 +21,10 @@ let
>      let
>        info =
>          libwebrtc-info.${version} or (throw ''
> -          Unsupported version of pub package 'flutter_webrtc': ${version}
> +            Unsupported version of pub package 'flutter_webrtc': ${version}

uh, maybe i messed up while threading the treefmt through the rebase? i'll rerun it when i update the pr next
