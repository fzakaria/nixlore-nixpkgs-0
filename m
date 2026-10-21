From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fluffychat: 2.9.4 -> 2.11.1
Date: Wed, 21 Oct 2026 14:32:12 +0000
Message-ID: <575985.rc4338113193@nixpkgs.nixlore.dev>
In-Reply-To: <575985.patch.c0b1a1480495@nixpkgs.nixlore.dev>
References: <575985@nixpkgs.nixlore.dev> <575985.patch.c0b1a1480495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575985#discussion_r4338113193
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluffychat/package.nix b/pkgs/by-name/fl/fluffychat/package.nix
> @@ -2,53 +2,34 @@
> [...]
>        repo = "fluffychat";
>        tag = "v${version}";
> -      hash = "sha256-nL0zyOg3pXbgg9hkXzq6B2igmUQ5jkTVlVi7k8TLggA=";
> +      hash = "sha256-l0NyKVjZvbvQNriouAA4FwhLD64L5OE1RJssqPRXcto=";
>      };
>  
>      inherit pubspecLock;
> +    #gitHashes.matrix = "";

delete?
