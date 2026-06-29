From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syngery: migrate to pcre2
Date: Mon, 29 Jun 2026 06:52:13 +0000
Message-ID: <532627.rc3489799811@nixpkgs.nixlore.dev>
In-Reply-To: <532627.patch.323817356da0@nixpkgs.nixlore.dev>
References: <532627@nixpkgs.nixlore.dev> <532627.patch.323817356da0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532627#discussion_r3489799811
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/synergy/package.nix b/pkgs/by-name/sy/synergy/package.nix
> @@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
>    buildInputs = [
>      libsForQt5.qttools # Used for translations even when not building the GUI
>      openssl
> -    pcre
> +    pcre2

```suggestion
```
