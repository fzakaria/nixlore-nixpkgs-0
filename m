From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/manual: init example packaging guide
Date: Fri, 03 Jul 2026 10:34:19 +0000
Message-ID: <537480.rc3519278370@nixpkgs.nixlore.dev>
In-Reply-To: <537480.rc3519180786@nixpkgs.nixlore.dev>
References: <537480@nixpkgs.nixlore.dev> <537480.rc3519180786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537480#discussion_r3519278370
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/index.md b/doc/languages-frameworks/index.md
> @@ -2,6 +2,8 @@
>  
>  The [standard build environment](#chap-stdenv) makes it easy to build typical Autotools-based packages with very little code. Any other kind of package can be accommodated by overriding the appropriate phases of `stdenv`. However, there are specialised functions in Nixpkgs to easily build packages for other programming languages, such as Perl or Haskell. These are described in this chapter.
>  
> +New to packaging? Start with [](#chap-first-package), then return here for the ecosystem you need.

Not sure what you mean by "entrypoint" its more like: "if you landed here"

Personally don't agree on the DAG claim. Link structure is not a strict DAG. (Though there is no a graph written down anywhere) user workflows are non-linear
