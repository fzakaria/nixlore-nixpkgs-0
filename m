From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inotify-tools: 4.25.9.0 -> 4.26.270
Date: Fri, 23 Oct 2026 07:08:49 +0000
Message-ID: <573758.rc4357025889@nixpkgs.nixlore.dev>
In-Reply-To: <573758.rc4354414059@nixpkgs.nixlore.dev>
References: <573758@nixpkgs.nixlore.dev> <573758.rc4354414059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573758#discussion_r4357025889
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inotify-tools/package.nix b/pkgs/by-name/in/inotify-tools/package.nix
> @@ -1,28 +1,23 @@
>  {
>    lib,
> -  stdenv,
> -  autoreconfHook,
> +  rustPlatform,
>    fetchFromGitHub,
>    nix-update-script,
>    fanotifySupport ? true,

Pulled and squashed. Thank you!
