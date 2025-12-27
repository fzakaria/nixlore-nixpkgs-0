From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mop: 1.0.0 -> 0-unstable-2025-12-20
Date: Sat, 27 Dec 2025 00:57:49 +0000
Message-ID: <472797.rc2648788322@nixpkgs.nixlore.dev>
In-Reply-To: <472797.patch.b4c8350fb327@nixpkgs.nixlore.dev>
References: <472797@nixpkgs.nixlore.dev> <472797.patch.b4c8350fb327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472797#discussion_r2648788322
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mop/package.nix b/pkgs/by-name/mo/mop/package.nix
> @@ -4,25 +4,21 @@
> [...]
> -    rev = "v${version}";
> -    sha256 = "sha256-oe8RG8E7xcp3ZqdDXYvpOVF3AfeSBFMherHD1YYFE/M=";
> +    rev = "64f37500a195d9c4e01eb3a97199b00515e9fd7a";
> +    hash = "sha256-j6+bzWfYTBMjgJbyd6JQno2eFTUGHYAv8c4x1Ocp878=";
>    };
>  
> -  vendorHash = "sha256-kLQH7mMmBSsS9av+KnnEuBwiH6hzBOSozrn+1X+8774=";
> +  vendorHash = "sha256-Jq6SMnCUvuccEP85x1EEYnafUEeBT+AmqeikFvesMYY=";

```console
mop-unstable-2025-12-20-go-modules> Running phase: installPhase
error: hash mismatch in fixed-output derivation '/nix/store/h808dmzdnifb15zjrpwziigmxhw9p6q5-mop-unstable-2025-12-20-go-modules.drv':
        likely URL: (unknown)
         specified: sha256-Jq6SMnCUvuccEP85x1EEYnafUEeBT+AmqeikFvesMYY=
            got:    sha256-la+OBaOekmGT+Qq+tDnTu5lrtyiEuKTwTv+rCo+phwM=
```
