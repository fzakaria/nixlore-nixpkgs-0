From: "szympajka" <szympajka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shira: 1.7.1-unstable-2025-08-31 -> 1.8.2
Date: Thu, 12 Mar 2026 16:00:12 +0000
Message-ID: <497114.rc2925699185@nixpkgs.nixlore.dev>
In-Reply-To: <497114.patch.0b28effa8c26@nixpkgs.nixlore.dev>
References: <497114@nixpkgs.nixlore.dev> <497114.patch.0b28effa8c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497114#discussion_r2925699185
X-GitHub-Login: szympajka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shira/package.nix b/pkgs/by-name/sh/shira/package.nix
> @@ -5,20 +5,20 @@
> [...]
> -    rev = "a7478efa434597324458441f328c1b2f84c04dbc";
> -    hash = "sha256-k15GaOmS0rlQBQldnLo1SzIyCkNQux6P5b7ZG2BIa90=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-SgxEvIpjRfc0saoarqw8KySwhbk1UYCGjMcbhhWMhZg=";
>    };
>  
>    build-system = [
> -    python3Packages.flit-core

**❔ question:** ‏Is this change expected?
