From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amber-lang: 0.4.0-alpha -> 0.5.1-alpha
Date: Mon, 05 Jan 2026 04:16:32 +0000
Message-ID: <476414.rc2660240628@nixpkgs.nixlore.dev>
In-Reply-To: <476414.patch.c78b82c84c91@nixpkgs.nixlore.dev>
References: <476414@nixpkgs.nixlore.dev> <476414.patch.c78b82c84c91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476414#discussion_r2660240628
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amber-lang/package.nix b/pkgs/by-name/am/amber-lang/package.nix
> @@ -15,21 +15,20 @@
> [...]
> -    hash = "sha256-N9G/2G8+vrpr1/K7XLwgW+X2oAyAaz4qvN+EbLOCU1Q=";
> +    hash = "sha256-v1uJe3vVGKXaZcQzdoYzu/bJKMQnS4IYET4QLPW+J8Y=";
>    };
>  
>    patches = [
> -    # https://github.com/amber-lang/amber/pull/686
> -    ./fix_gnused_detection.patch
> +    ./fix_word_boundaries.patch

Please either switch to `fetchpatch` or link the PR here, and indicate this can be removed in next version
