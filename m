From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: 7.73.0 -> 7.75.1
Date: Wed, 15 Oct 2025 17:29:05 +0000
Message-ID: <452197.rc2433423297@nixpkgs.nixlore.dev>
In-Reply-To: <452197.rc2433046420@nixpkgs.nixlore.dev>
References: <452197@nixpkgs.nixlore.dev> <452197.rc2433046420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452197#discussion_r2433423297
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/ringrtc.nix b/pkgs/by-name/si/signal-desktop/ringrtc.nix
> @@ -19,16 +19,16 @@ let
>  in
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "ringrtc";
> -  version = "2.58.1";
> +  version = "2.59.0";

Thanks for the patch, done.
