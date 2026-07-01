From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/fixed-point-arguments: restructure chapter to make it more approachable
Date: Wed, 01 Jul 2026 20:10:08 +0000
Message-ID: <537509.rc3508767365@nixpkgs.nixlore.dev>
In-Reply-To: <537509.rc3508706931@nixpkgs.nixlore.dev>
References: <537509@nixpkgs.nixlore.dev> <537509.rc3508706931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537509#discussion_r3508767365
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -1,46 +1,41 @@
>  # Fixed-point arguments of build helpers {#chap-build-helpers-finalAttrs}
>  
> -As mentioned in the beginning of this part, `stdenv.mkDerivation` could alternatively accept a fixed-point function. The input of this function, typically named `finalAttrs`, is expected to be the final state of the attribute set.  A build helper like this is said to accept **fixed-point arguments**.
> +`stdenv.mkDerivation` accepts a fixed-point function instead of a plain attribute set:

Also may be worth linking "fixed-point function" to `lib.fix` docs. Fixed points are one of the most magical concepts in Nixpkgs, and the earlier new readers find that piece, which IMO does a very good job at demystifying it, the better.
