From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icestorm: 2020.12.04 -> 0-unstable-2025-06-03
Date: Mon, 04 Aug 2025 09:54:53 +0000
Message-ID: <430846.rc2250990480@nixpkgs.nixlore.dev>
In-Reply-To: <430846.patch.bffa59d5bc77@nixpkgs.nixlore.dev>
References: <430846@nixpkgs.nixlore.dev> <430846.patch.bffa59d5bc77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430846#discussion_r2250990480
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icestorm/package.nix b/pkgs/by-name/ic/icestorm/package.nix
> @@ -18,44 +19,42 @@
> [...]
> -    sha256 = "0vxhqs2fampglg3xlfwb35229iv96kvlwp1gyxrdrmlpznhkqdrk";
> +    rev = "f31c39cc2eadd0ab7f29f34becba1348ae9f8721";
> +    hash = "sha256-SLSxqgVsYMUxv8YjY1iRLnVFiIAhk/GKmZr4Ido0A3o=";
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [
>      passthru.pythonPkg

```suggestion
    finalAttrs.passthru.pythonPkg
```
