From: "kawayww" <kawayww@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tola: 0.8.1 -> 0.8.3
Date: Sun, 29 Nov 2026 05:01:17 +0000
Message-ID: <594681.rc4730112920@nixpkgs.nixlore.dev>
In-Reply-To: <594681.patch.d358869a35f0@nixpkgs.nixlore.dev>
References: <594681@nixpkgs.nixlore.dev> <594681.patch.d358869a35f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594681#discussion_r4730112920
X-GitHub-Login: kawayww
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tola/package.nix b/pkgs/by-name/to/tola/package.nix
> @@ -57,6 +61,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      maintainers = with lib.maintainers; [
>        kawayww
>        matthiasbeyer
> +      jthulhu

nit (non-blocking): It would be cleaner to split this into a separate commit (e.g.: `tola: add jthulhu as maintainer`).
