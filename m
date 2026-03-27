From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: 5.13.0 -> 7.10.0
Date: Fri, 27 Mar 2026 07:59:28 +0000
Message-ID: <503891.rc2999537335@nixpkgs.nixlore.dev>
In-Reply-To: <503891.patch.00cd56ffffd0@nixpkgs.nixlore.dev>
References: <503891@nixpkgs.nixlore.dev> <503891.patch.00cd56ffffd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503891#discussion_r2999537335
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suitesparse/package.nix b/pkgs/by-name/su/suitesparse/package.nix
> @@ -21,7 +22,7 @@ let
>  in
>  effectiveStdenv.mkDerivation rec {
>    pname = "suitesparse";

```suggestion
  __structuredAttrs = true;
  strictDeps = true;

  pname = "suitesparse";
```
