From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: state benefit of fixed point arguments
Date: Wed, 01 Jul 2026 19:45:31 +0000
Message-ID: <537499.rc3508638536@nixpkgs.nixlore.dev>
In-Reply-To: <537499.rc3507971801@nixpkgs.nixlore.dev>
References: <537499@nixpkgs.nixlore.dev> <537499.rc3507971801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537499#discussion_r3508638536
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -204,25 +204,9 @@ following are specific to `buildPythonPackage`:
> [...]
>  
> -##### Using fixed-point arguments {#buildpythonpackage-fixed-point-arguments}
> +##### Writing override-compatible packages {#buildpythonpackage-fixed-point-arguments}
>  
> -Both `buildPythonPackage` and `buildPythonApplication` support [fixed-point arguments](#chap-build-helpers-finalAttrs), similar to `stdenv.mkDerivation`.
> -This allows you to reference the final attributes of the derivation.
> -
> -Instead of using `rec`:

I'd favour removing the `rec` examples

These guide are not only for people working on nixpkgs but should mostly orient towards general users, there might be tons of other bad-practices we arent even aware of yet. For the bad ones in nixpkgs we can write dedicated maintainer/contributing sections.
