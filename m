From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qimgv: update to `1.0.3-unstable-2026-01-19`, add blur support
Date: Thu, 19 Feb 2026 18:43:42 +0000
Message-ID: <492063.rc2829547685@nixpkgs.nixlore.dev>
In-Reply-To: <492063.patch.802a48584dd1@nixpkgs.nixlore.dev>
References: <492063@nixpkgs.nixlore.dev> <492063.patch.802a48584dd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492063#discussion_r2829547685
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qi/qimgv/package.nix b/pkgs/by-name/qi/qimgv/package.nix
> @@ -12,13 +12,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "qimgv";
> -  version = "1.0.3-unstable-2024-10-11";
> +  version = "1.0.3-unstable-2025-07-21";

This seems wrong?

The commit you pointed to was committed on 19 January 2026, not 21 July 2025... https://github.com/easymodo/qimgv/commit/3127a2d211b124ad4fcf853d01e6df9323bdfdc3
