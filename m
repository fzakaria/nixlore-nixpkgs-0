From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpmalloc: init at 1.4.5
Date: Tue, 21 Oct 2025 16:35:35 +0000
Message-ID: <451140.rc2448979924@nixpkgs.nixlore.dev>
In-Reply-To: <451140.rc2448831286@nixpkgs.nixlore.dev>
References: <451140@nixpkgs.nixlore.dev> <451140.rc2448831286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451140#discussion_r2448979924
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpmalloc/package.nix b/pkgs/by-name/rp/rpmalloc/package.nix
> @@ -0,0 +1,174 @@
> [...]
> +    (
> +      if stdenv.cc.isGNU then
> +        "gcc"
> +      else if stdenv.cc.isClang then
> +        "clang"
> +      else
> +        throw "unsupported compiler"
> +    )

I am unsure how that makes debugging easier
