From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netbsd: Upgrade to 11, and switch to GCC NG
Date: Tue, 13 Oct 2026 18:48:37 +0000
Message-ID: <573715.rc4262676512@nixpkgs.nixlore.dev>
In-Reply-To: <573715.patch.7dec9faae32b@nixpkgs.nixlore.dev>
References: <573715@nixpkgs.nixlore.dev> <573715.patch.7dec9faae32b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573715#discussion_r4262676512
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/source.nix b/pkgs/os-specific/bsd/netbsd/pkgs/source.nix
> @@ -1,12 +1,46 @@
> [...]
> +  #
> +  # `gnusrc` (the imported gcc/binutils) and `xsrc` (X11) are deliberately left
> +  # out. Nothing in this package set builds either, and together they are a
> +  # further ~450MB of download.
> +  #
> +  # These hashes are transcribed from the `SHA512` file NetBSD publishes beside
> +  # the sets, so the pin is to upstream's own checksums rather than to a digest
> +  # we generated ourselves.

Lets get a URL for this
