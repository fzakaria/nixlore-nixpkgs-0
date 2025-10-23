From: "sarunint" <sarunint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: fix build failure with Qt 6.10
Date: Thu, 23 Oct 2025 13:31:28 +0000
Message-ID: <454758.c3437016096@nixpkgs.nixlore.dev>
In-Reply-To: <454758@nixpkgs.nixlore.dev>
References: <454758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454758#issuecomment-3437016096
X-GitHub-Login: sarunint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi! I'm testing your pull request with nixpkgs-review, but the build still fails.
> 
> There's a slightly better fix from [upstream](https://github.com/musescore/MuseScore/pull/30691). I've tested importing that patch directly and it works.
> 
> I've applied the patch with the following code:
> 
> ```nix
>   patches = [
>     (
>       fetchpatch2 {
>         url = "https://patch-diff.githubusercontent.com/raw/musescore/MuseScore/pull/30691.patch";
>         hash = "sha256-MfHLFQbgvgNTd5G3mxCMlS7bF8LrNWMLZUQ+A21l/RM=";
>       }
>     )
>   ];
> ```

I think the fix from musescore/MuseScore#30422 needs to be applied too.

Also 4.6.3 is released, maybe we can knock 2 birds out with 1 stone. 😉
