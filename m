From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Thu, 07 May 2026 16:34:42 +0000
Message-ID: <514876.rc3203088711@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.969b9869177e@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.969b9869177e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3203088711
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mathic/package.nix b/pkgs/by-name/ma/mathic/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    # not running checks
> +    "--without-gtest"
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  installFlags = "PREFIX=$(out)";
> +

```suggestion
```
I think Nixpkgs' `stdenv` lets the `./configure` script know about this on its own.
