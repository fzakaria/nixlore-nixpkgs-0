From: "Cosipa" <Cosipa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fido2-manage: 0-unstable-2025-06-06 -> 0.2.3
Date: Tue, 24 Nov 2026 12:40:33 +0000
Message-ID: <585745.rc4680107392@nixpkgs.nixlore.dev>
In-Reply-To: <585745.rc4679742008@nixpkgs.nixlore.dev>
References: <585745@nixpkgs.nixlore.dev> <585745.rc4679742008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585745#discussion_r4680107392
X-GitHub-Login: Cosipa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fido2-manage/libfido2.nix b/pkgs/by-name/fi/fido2-manage/libfido2.nix
> @@ -0,0 +1,26 @@
> [...]
> +  stdenv,
> +  libfido2,
> +  fetchurl,
> +  src,
> +}:
> +# Upstream's CCID transport and JSON extensions target libfido2 1.15.0.
> +libfido2.overrideAttrs (
> +  finalAttrs: oldAttrs: {

Understood, copied the relevant code
