From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.28.0
Date: Sun, 22 Mar 2026 02:00:09 +0000
Message-ID: <502031.rc2970667492@nixpkgs.nixlore.dev>
In-Reply-To: <502031.patch.4855a49b47af@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev> <502031.patch.4855a49b47af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031#discussion_r2970667492
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krr/package.nix b/pkgs/by-name/kr/krr/package.nix
> @@ -8,45 +8,72 @@
> [...]
> -    hash = "sha256-Bc1Ql3z/UmOXE2RJYC5/sE4a3MFdE06I3HwKY+SdSlk=";
> +    hash = "sha256-1wCvoqlFBgC7SSPdq13q4CjR/rJnhv5g/xrty9YUQtg=";
>    };
>  
>    postPatch = ''
>      substituteInPlace robusta_krr/__init__.py \
> -      --replace-warn '1.7.0-dev' '${version}'
> +      --replace-warn 'dev' '${version}'

```suggestion
      --replace-fail 'dev' '${version}'
```
