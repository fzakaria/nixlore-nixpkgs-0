From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fido2-manage: 0-unstable-2025-06-06 -> 0.2.3
Date: Fri, 20 Nov 2026 01:15:54 +0000
Message-ID: <585745.rc4637303650@nixpkgs.nixlore.dev>
In-Reply-To: <585745.patch.0fb742ee1647@nixpkgs.nixlore.dev>
References: <585745@nixpkgs.nixlore.dev> <585745.patch.0fb742ee1647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585745#discussion_r4637303650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fido2-manage/libfido2.nix b/pkgs/by-name/fi/fido2-manage/libfido2.nix
> @@ -0,0 +1,24 @@
> [...]
> +}:
> +# Upstream's CCID transport and JSON extensions target libfido2 1.15.0.
> +libfido2.overrideAttrs (oldAttrs: {
> +  pname = "libfido2-token2";
> +  version = "1.15.0";
> +
> +  src = fetchurl {
> +    url = "https://developers.yubico.com/libfido2/Releases/libfido2-1.15.0.tar.gz";

Please substitute the version number in the URL
