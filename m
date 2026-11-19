From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cadical: 3.0.1 -> 3.1.0 and fix darwin build
Date: Thu, 19 Nov 2026 16:18:53 +0000
Message-ID: <590499.rc4631650640@nixpkgs.nixlore.dev>
In-Reply-To: <590499.patch.5a958a002e5e@nixpkgs.nixlore.dev>
References: <590499@nixpkgs.nixlore.dev> <590499.patch.5a958a002e5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590499#discussion_r4631650640
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cadical/package.nix b/pkgs/by-name/ca/cadical/package.nix
> @@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
>      rev = "rel-${finalAttrs.version}";
>      hash =
>        {
> -        "3.0.1" = "sha256-oHebG9VBtEnxmBpfP6A/f/UNIx2AXbLPs0NHPoNlZfY=";
> +        "3.1.0" = "sha256-yXS0sLkTDOlaOAovoot3omE8ylHk8mYD3y5CptXbCQc=";
>          "3.0.0" = "sha256-pymbSC6bwQQ0YCtJd3xWZiC22UEkFiKSLObSOnoQj9I=";

```suggestion
        "3.0.1" = "sha256-oHebG9VBtEnxmBpfP6A/f/UNIx2AXbLPs0NHPoNlZfY=";
```
Definitely not blocking, but how about keeping 3.0.1 around instead of/in addition to 3.0.0?

(Mainly motivated by 3.0.1 being what [lean4](https://github.com/leanprover/lean4/blob/86b17eabcd56925809598be76a87d3f9b717bdbb/CMakeLists.txt#L86) is pinning upstream, though it seems reasonable to keep the last release in the 3.0.x series?)
