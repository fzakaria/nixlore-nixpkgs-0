From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: 5.13.0 -> 7.10.0
Date: Fri, 27 Mar 2026 07:58:46 +0000
Message-ID: <503891.rc2999535154@nixpkgs.nixlore.dev>
In-Reply-To: <503891@nixpkgs.nixlore.dev>
References: <503891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503891#discussion_r2999535154
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix
> @@ -21,7 +22,7 @@ let
>  in
>  effectiveStdenv.mkDerivation rec {

```suggestion
effectiveStdenv.mkDerivation (finalAttrs: {
```
