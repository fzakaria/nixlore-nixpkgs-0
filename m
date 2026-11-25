From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamback: 0.3.6 -> 1.1.2-unstable-2025-11-12
Date: Wed, 25 Nov 2026 00:43:45 +0000
Message-ID: <446958.rc4688619140@nixpkgs.nixlore.dev>
In-Reply-To: <446958.patch.b10e6ec819ce@nixpkgs.nixlore.dev>
References: <446958@nixpkgs.nixlore.dev> <446958.patch.b10e6ec819ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446958#discussion_r4688619140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamback/package.nix b/pkgs/by-name/st/steamback/package.nix
> @@ -1,21 +1,23 @@
> [...]
> +    rev = "c059ee3a3a0fe7bac8865224392ef6e70f9ea84c";
> +    hash = "sha256-APn0KRPIVlhASQofaTtorJrdqiCw+CwzYkORhaRNQ6s=";
>    };
>  
>    build-system = with python3Packages; [
> -    setuptools
> +    poetry-core
>      setuptools-scm

```suggestion
```
