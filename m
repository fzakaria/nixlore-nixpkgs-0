From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspellDicts.en*: 2018.04.16 -> 2020.12.07
Date: Wed, 29 Oct 2025 19:15:39 +0000
Message-ID: <439750.rc2475005876@nixpkgs.nixlore.dev>
In-Reply-To: <439750.patch.36aa1d3696c1@nixpkgs.nixlore.dev>
References: <439750@nixpkgs.nixlore.dev> <439750.patch.36aa1d3696c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439750#discussion_r2475005876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
> @@ -376,8 +376,8 @@ rec {
>      srcFileName = "en_US";
>      dictFileName = "en_US";
>      src = fetchurl {
> -      url = "mirror://sourceforge/wordlist/speller/2018.04.16/hunspell-en_US-2018.04.16.zip";
> -      sha256 = "18hbncvqnckzqarrmnzk58plymjqyi93k4qj98fac5mr71jbmzaf";
> +      url = "mirror://sourceforge/wordlist/speller/2018.04.16/hunspell-en_US-2020.12.07.zip";
> +      sha256 = "YWNIrWRacW2RyKZkUGXnEPFendo//vYM337IpOJ5da8=";

```suggestion
      hash = "sha256-YWNIrWRacW2RyKZkUGXnEPFendo//vYM337IpOJ5da8=";
```
also please do this also for the other hashes to not cut of the sri hash
