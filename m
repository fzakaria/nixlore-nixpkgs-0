From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: fix typos in md files
Date: Thu, 04 Sep 2025 12:52:22 +0000
Message-ID: <439306.rc2322022361@nixpkgs.nixlore.dev>
In-Reply-To: <439306.patch.1e82a2f358a5@nixpkgs.nixlore.dev>
References: <439306@nixpkgs.nixlore.dev> <439306.patch.1e82a2f358a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439306#discussion_r2322022361
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -1,6 +1,6 @@
>  # Fixed-point arguments of build helpers {#chap-build-helpers-finalAttrs}
>  
> -As mentioned in the beginning of this part, `stdenv.mkDerivation` could alternatively accept a fixed-point function. The input of such function, typically named `finalAttrs`, is expected to be the final state of the attribute set.
> +As mentioned in the beginning of this part, `stdenv.mkDerivation` could alternatively accept a fixed-point function. The input of such a function, typically named `finalAttrs`, is expected to be the final state of the attribute set.

```suggestion
As mentioned in the beginning of this part, `stdenv.mkDerivation` could alternatively accept a fixed-point function. The input of this function, typically named `finalAttrs`, is expected to be the final state of the attribute set.
```
