From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/manual: init example packaging guide
Date: Fri, 03 Jul 2026 10:15:21 +0000
Message-ID: <537480.rc3519180786@nixpkgs.nixlore.dev>
In-Reply-To: <537480.patch.acfc12be479f@nixpkgs.nixlore.dev>
References: <537480@nixpkgs.nixlore.dev> <537480.patch.acfc12be479f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537480#discussion_r3519180786
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/index.md b/doc/languages-frameworks/index.md
> @@ -2,6 +2,8 @@
>  
>  The [standard build environment](#chap-stdenv) makes it easy to build typical Autotools-based packages with very little code. Any other kind of package can be accommodated by overriding the appropriate phases of `stdenv`. However, there are specialised functions in Nixpkgs to easily build packages for other programming languages, such as Perl or Haskell. These are described in this chapter.
>  
> +New to packaging? Start with [](#chap-first-package), then return here for the ecosystem you need.

Not super sure this is the right entry point, but if you are, at least this should be an admonition, right?

Also the guide isn't making it better by referring back to here. For simplicity, I recommend keeping links roughly a DAG for now, i.e. removing this line.
