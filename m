From: "kylesferrazza" <kylesferrazza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] memos: 0.25.2 -> 0.25.3
Date: Sat, 06 Dec 2025 16:45:27 +0000
Message-ID: <466674.rc2595112459@nixpkgs.nixlore.dev>
In-Reply-To: <466674.rc2594780062@nixpkgs.nixlore.dev>
References: <466674@nixpkgs.nixlore.dev> <466674.rc2594780062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466674#discussion_r2595112459
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memos/package.nix b/pkgs/by-name/me/memos/package.nix
> @@ -52,7 +52,7 @@ let
>  
>      outputHashMode = "recursive";
>      outputHashAlgo = "sha256";
> -    outputHash = "sha256-j9jBxhDi1COowOh5sDjOuVJdHf2/RSwZ0cQUD/j2jt0=";
> +    outputHash = "sha256-im9eVhsJ7sIxdYPugUP5Gi/ugr4I1c8aa3UzuArOxp8=";

Hmm okay, I'm not a protobuf expert but maybe I'll look around nixpkgs for prior work on reducing nondeterminism in protobuf generation
