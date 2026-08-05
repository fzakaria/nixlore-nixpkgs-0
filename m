From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib25519: fix `meta.{homepage,description,changelog,license}`
Date: Wed, 05 Aug 2026 05:34:25 +0000
Message-ID: <549383.rc3718201100@nixpkgs.nixlore.dev>
In-Reply-To: <549383.rc3718101305@nixpkgs.nixlore.dev>
References: <549383@nixpkgs.nixlore.dev> <549383.rc3718101305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549383#discussion_r3718201100
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lib25519/package.nix b/pkgs/by-name/li/lib25519/package.nix
> @@ -67,11 +67,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    meta = {
> -    homepage = "https://randombytes.cr.yp.to/";
> -    description = "Simple API for applications generating fresh randomness";
> -    changelog = "https://randombytes.cr.yp.to/download.html";
> +    homepage = "https://lib25519.cr.yp.to";
> +    description = "Microlibrary for X25519/Ed25519 cryptography";
> +    changelog = "https://lib25519.cr.yp.to/download.html";
>      license = with lib.licenses; [

Good catch!

Done.

I should probably revise `pkgs.librandombytes`’ as well.
