From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mill: 1.1.8 -> 1.1.10
Date: Fri, 09 Oct 2026 12:05:49 +0000
Message-ID: <572084.rc4229901036@nixpkgs.nixlore.dev>
In-Reply-To: <572084.patch.de8f175dc040@nixpkgs.nixlore.dev>
References: <572084@nixpkgs.nixlore.dev> <572084.patch.de8f175dc040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572084#discussion_r4229901036
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mill/package.nix b/pkgs/by-name/mi/mill/package.nix
> @@ -42,7 +42,7 @@ let
>  in
>  stdenvNoCC.mkDerivation rec {
>    pname = "mill";
> -  version = "1.1.8";
> +  version = "1.1.10";

```suggestion
  version = "1.1.10";
  
  __structuredAttrs = true;
  strictDeps = true;
```
