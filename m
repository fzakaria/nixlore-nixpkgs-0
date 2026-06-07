From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glad: init at 2.0.8
Date: Sun, 07 Jun 2026 18:31:30 +0000
Message-ID: <529172.rc3369875942@nixpkgs.nixlore.dev>
In-Reply-To: <529172.patch.39a6aea8c7f0@nixpkgs.nixlore.dev>
References: <529172@nixpkgs.nixlore.dev> <529172.patch.39a6aea8c7f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529172#discussion_r3369875942
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glad/package.nix b/pkgs/by-name/gl/glad/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      asl20
> +      mit
> +    ];
> +    maintainers = with lib.maintainers; [
> +      nooneknowspeter
> +    ];
> +    mainProgram = "glad";
> +    platforms = lib.platforms.all;

Python builder already predefines platforms, so no need to specify `all` if there's no restrictions: https://github.com/NixOS/nixpkgs/blob/00d11bfb729d2abaf8bf8497f266518a88a47aee/pkgs/development/interpreters/python/mk-python-derivation.nix#L430-L435
```suggestion
```
