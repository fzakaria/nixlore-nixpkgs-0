From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wolfssl: drop
Date: Tue, 07 Apr 2026 02:47:00 +0000
Message-ID: <504471.rc3042621244@nixpkgs.nixlore.dev>
In-Reply-To: <504471.patch.ebb013106f3c@nixpkgs.nixlore.dev>
References: <504471@nixpkgs.nixlore.dev> <504471.patch.ebb013106f3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504471#discussion_r3042621244
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
> @@ -127,6 +127,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      curl
> +    # wolfSSL is `GPL-3.0-or-later`, which would make this a licence
> +    # violation by default, but contains a bizarre list of projects
> +    # that it allows to use it under `GPL-2.0-only`, which at the time
> +    # of writing includes RPCS3:
> +    # <https://github.com/wolfSSL/wolfssl/blob/master/LICENSING>.
> +    #
> +    # Your guess is as good as mine as to the full implications.

I would like to ref: https://github.com/wolfSSL/wolfssl/pull/9682 they have been added to the exception list. This is merged so this comment is no longer needed.
