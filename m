From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tola: 0.8.1 -> 0.8.3
Date: Wed, 02 Dec 2026 17:29:22 +0000
Message-ID: <594681.rc4773441948@nixpkgs.nixlore.dev>
In-Reply-To: <594681.rc4730112920@nixpkgs.nixlore.dev>
References: <594681@nixpkgs.nixlore.dev> <594681.rc4730112920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594681#discussion_r4773441948
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tola/package.nix b/pkgs/by-name/to/tola/package.nix
> @@ -57,6 +61,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      maintainers = with lib.maintainers; [
>        kawayww
>        matthiasbeyer
> +      jthulhu

I'll move it to its own commit.
