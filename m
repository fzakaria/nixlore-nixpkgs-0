From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] try: 0.2.0-unstable-2025-02-25 -> 0.2.1
Date: Wed, 16 Sep 2026 19:59:04 +0000
Message-ID: <563740.rc4030220780@nixpkgs.nixlore.dev>
In-Reply-To: <563740.patch.3c08b96c3d43@nixpkgs.nixlore.dev>
References: <563740@nixpkgs.nixlore.dev> <563740.patch.3c08b96c3d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563740#discussion_r4030220780
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/try/package.nix b/pkgs/by-name/tr/try/package.nix
> @@ -14,13 +14,13 @@
> [...]
> +  version = "0.2.1";
>  
>    src = fetchFromGitHub {
>      owner = "binpash";
>      repo = "try";
> -    rev = "67052d8f20725f3cdc22ffaec33f7b7c14f1eb6b";
> -    hash = "sha256-8mfCmqN50pRAeNTJUlRVrRQulWon4b2OL4Ug/ygBhB0=";
> +    rev = "43217dd3700124ae0beeb9742b64ff2ef583d59e";

Please use `tag = `
