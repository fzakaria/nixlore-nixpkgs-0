From: "zivarah" <zivarah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add rust opt-in
Date: Mon, 05 Jan 2026 02:26:58 +0000
Message-ID: <476300.rc2660133210@nixpkgs.nixlore.dev>
In-Reply-To: <476300.rc2660128266@nixpkgs.nixlore.dev>
References: <476300@nixpkgs.nixlore.dev> <476300.rc2660128266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476300#discussion_r2660133210
X-GitHub-Login: zivarah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
> @@ -186,6 +189,10 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optionals withLibsecret [
>      glib
>      libsecret
> +  ]
> +  ++ lib.optionals rustSupport [
> +    cargo
> +    rustc

Resolved by https://github.com/NixOS/nixpkgs/pull/477018
