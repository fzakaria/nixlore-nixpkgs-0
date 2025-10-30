From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakehttp: init at 0.9.18
Date: Thu, 30 Oct 2025 18:20:52 +0000
Message-ID: <457016.rc2479083421@nixpkgs.nixlore.dev>
In-Reply-To: <457016.patch.27ea5b1a4615@nixpkgs.nixlore.dev>
References: <457016@nixpkgs.nixlore.dev> <457016.patch.27ea5b1a4615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457016#discussion_r2479083421
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fakehttp/package.nix b/pkgs/by-name/fa/fakehttp/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    libnetfilter_queue
> +    libnfnetlink
> +    libmnl
> +  ];
> +
> +  makeFlags = [
> +    "CC=${stdenv.cc.targetPrefix}cc"
> +    "STRIP=${stdenv.cc.targetPrefix}strip"

```suggestion
    "CROSS_PREFIX=stdenv.cc.targetPrefix
```
