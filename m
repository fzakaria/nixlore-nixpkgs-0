From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fava: 1.30.13 -> 1.30.16, simplify frontend compilation
Date: Tue, 11 Aug 2026 21:34:41 +0000
Message-ID: <550920.rc3761887096@nixpkgs.nixlore.dev>
In-Reply-To: <550920.patch.fdf98ad2046b@nixpkgs.nixlore.dev>
References: <550920@nixpkgs.nixlore.dev> <550920.patch.fdf98ad2046b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550920#discussion_r3761887096
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fava/default.nix b/pkgs/development/python-modules/fava/default.nix
> @@ -14,50 +14,34 @@
> [...]
> -    '';
> -  });
> -in
> -buildPythonPackage {
> +buildPythonPackage (finalAttrs: {
>    pname = "fava";
> -  inherit (src) version;
> +  version = "3.10.14";

```suggestion
  version = "1.30.14";
```
