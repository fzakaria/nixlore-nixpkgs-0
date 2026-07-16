From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.64.0 -> 0.67.0
Date: Thu, 16 Jul 2026 04:32:07 +0000
Message-ID: <540920.rc3592652663@nixpkgs.nixlore.dev>
In-Reply-To: <540920.rc3590281705@nixpkgs.nixlore.dev>
References: <540920@nixpkgs.nixlore.dev> <540920.rc3590281705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540920#discussion_r3592652663
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/ponyc/package.nix b/pkgs/by-name/po/ponyc/package.nix
> @@ -8,13 +8,12 @@
> [...]
> -  makeWrapper,
>    openssl,
>    pcre2,
>    pony-corral,
>    python3,
>    zlib,
> -  # Not really used for anything real, just at build time.
> +  ##  # Not really used for anything real, just at build time.

Thanks, once I confirm I have nixpkgs-review working on macos, I'll kick it off.

Once that's fully confirmed as working on aarch64-linux I'll do the tidying, write some brief docs to explain the patches and request a review from you.

Thanks!
