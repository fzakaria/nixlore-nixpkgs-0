From: "vavakado" <vavakado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.64.0 -> 0.67.0
Date: Wed, 15 Jul 2026 19:45:39 +0000
Message-ID: <540920.rc3590281705@nixpkgs.nixlore.dev>
In-Reply-To: <540920.patch.b360de16fc47@nixpkgs.nixlore.dev>
References: <540920@nixpkgs.nixlore.dev> <540920.patch.b360de16fc47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540920#discussion_r3590281705
X-GitHub-Login: vavakado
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

nitpicking, but why the `## #`?
