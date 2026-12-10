From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backrest: 1.14.1 -> 1.15.1
Date: Thu, 10 Dec 2026 10:32:04 +0000
Message-ID: <600245.rc4870896510@nixpkgs.nixlore.dev>
In-Reply-To: <600245.rc4870676409@nixpkgs.nixlore.dev>
References: <600245@nixpkgs.nixlore.dev> <600245.rc4870676409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600245#discussion_r4870896510
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210103204.K_c2pN2cTEDjJh4JFXrjFCmq8UuZ17X-Dhyey8SuDiU@z>

> diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
> @@ -98,15 +98,6 @@ buildGoModule (finalAttrs: {
>  
>    __structuredAttrs = true;
>  
> -  patches = [
> -    # https://github.com/garethgeorge/backrest/pull/1293
> -    ./0001-fix-rm-deprecated-import-github.com-ncruces-go-sqlit.patch
> -    # https://github.com/garethgeorge/backrest/pull/1294
> -    ./0002-fix-exit-after-printing-version.patch

Thanks. I'll remove them. I forgot to do it.
