From: "c31io" <c31io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] todesk: 4.7.2.0 -> 4.9.8.1
Date: Mon, 14 Sep 2026 08:27:35 +0000
Message-ID: <563106.rc4003412900@nixpkgs.nixlore.dev>
In-Reply-To: <563106.patch.c58c6308bd56@nixpkgs.nixlore.dev>
References: <563106@nixpkgs.nixlore.dev> <563106.patch.c58c6308bd56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563106#discussion_r4003412900
X-GitHub-Login: c31io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
> @@ -82,15 +86,11 @@ buildFHSEnv {
>      systemdMinimal
>      glib
>      libz
> -    bash

already in stdenv
