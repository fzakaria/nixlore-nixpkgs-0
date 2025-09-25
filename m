From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vial: build from source
Date: Thu, 25 Sep 2025 10:55:57 +0000
Message-ID: <445989.rc2378666037@nixpkgs.nixlore.dev>
In-Reply-To: <445989.patch.126449b7446b@nixpkgs.nixlore.dev>
References: <445989@nixpkgs.nixlore.dev> <445989.patch.126449b7446b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445989#discussion_r2378666037
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vial/package.nix b/pkgs/by-name/vi/vial/package.nix
> @@ -1,28 +1,62 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-TWcm+UgROpd5pX/EV0SMx52C9i9Ip9vT61OQhsTiRi8=";
>    };
> -
> -  appimageContents = appimageTools.extractType2 { inherit pname version src; };
>  in
> -appimageTools.wrapType2 {
> +python3Packages.buildPythonPackage {

```suggestion
python3Packages.buildPythonApplication {
```
