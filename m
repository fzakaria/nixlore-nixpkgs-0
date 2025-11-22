From: "dstremur" <dstremur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yafu: init at 3.0
Date: Sat, 22 Nov 2025 15:19:02 +0000
Message-ID: <463065.rc2553191887@nixpkgs.nixlore.dev>
In-Reply-To: <463065.patch.5020bee449be@nixpkgs.nixlore.dev>
References: <463065@nixpkgs.nixlore.dev> <463065.patch.5020bee449be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463065#discussion_r2553191887
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yafu/package.nix b/pkgs/by-name/ya/yafu/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +      factorization tool that uses several factoring algorithms including
> +      SIQS, ECM, and NFS. It can factor integers of varying sizes using
> +      different strategies optimized for the size of the number.
> +    '';
> +    homepage = "https://github.com/bbuhrow/yafu";
> +    license = lib.licenses.publicDomain;
> +    maintainers = with lib.maintainers; [ brubsby ];
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = [ "x86_64-linux" ];
```
