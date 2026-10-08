From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antiword: 0.37 -> 0.37-unstable-2026-06-03
Date: Thu, 08 Oct 2026 16:03:06 +0000
Message-ID: <565374.rc4221291340@nixpkgs.nixlore.dev>
In-Reply-To: <565374.patch.1e3a70eacf67@nixpkgs.nixlore.dev>
References: <565374@nixpkgs.nixlore.dev> <565374.patch.1e3a70eacf67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565374#discussion_r4221291340
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antiword/package.nix b/pkgs/by-name/an/antiword/package.nix
> @@ -1,33 +1,35 @@
> [...]
> +    repo = "antiword";
> +    rev = "82515aad16ceedc1061ae3777acb99c90d3d3e08";
> +    hash = "sha256-f3XklzP8ANgPI6JrHWUJpgKD4ZyQ5C8vQ/q0oHc63h4=";
>    };
>  
>    prePatch = ''
> -    sed -i -e "s|/usr/local/bin|$out/bin|g" -e "s|/usr/share|$out/share|g" Makefile antiword.h
>      substituteInPlace Makefile --replace "gcc" '$(CC)'

```suggestion
```
