From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tigervnc: fix build failed
Date: Fri, 12 Sep 2025 15:38:04 +0000
Message-ID: <442302.rc2344638428@nixpkgs.nixlore.dev>
In-Reply-To: <442302.rc2344102342@nixpkgs.nixlore.dev>
References: <442302@nixpkgs.nixlore.dev> <442302.rc2344102342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442302#discussion_r2344638428
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
> @@ -160,11 +162,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      gettext
> +    autoconf
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isLinux (
>      with xorg;
>      [
>        fontutil
> +      automake

I mean, if there is a valid reason to keep it linux-only, that makes sense of course. I just wanted to understand.
