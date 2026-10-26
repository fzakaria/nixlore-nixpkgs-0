From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fluffychat: 2.9.4 -> 2.11.1
Date: Mon, 26 Oct 2026 18:15:08 +0000
Message-ID: <575985.rc4380844026@nixpkgs.nixlore.dev>
In-Reply-To: <575985.patch.d034dd2cb172@nixpkgs.nixlore.dev>
References: <575985@nixpkgs.nixlore.dev> <575985.patch.d034dd2cb172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575985#discussion_r4380844026
X-GitHub-Login: tebriel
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

this spacing is an odd change here, is it treefmt from a previous commit or extraneous? if cleaning up from a previous commit we should move this there so that commit is valid.
