From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyobjc-framework-Quartz: init at 11.1
Date: Fri, 08 Aug 2025 05:56:13 +0000
Message-ID: <431855.rc2262003862@nixpkgs.nixlore.dev>
In-Reply-To: <431855.patch.6628f01cf517@nixpkgs.nixlore.dev>
References: <431855@nixpkgs.nixlore.dev> <431855.patch.6628f01cf517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431855#discussion_r2262003862
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-Quartz/default.nix b/pkgs/development/python-modules/pyobjc-framework-Quartz/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  meta = with lib; {
> +    description = ''Wrappers for the "Quartz" related frameworks on macOS'';
> +    homepage = "https://github.com/ronaldoussoren/pyobjc";
> +    license = licenses.mit;
> +    platforms = platforms.darwin;
> +    maintainers = with maintainers; [ toyboot4e ];
> +  };

```suggestion
  meta = {
    description = ''Wrappers for the "Quartz" related frameworks on macOS'';
    homepage = "https://github.com/ronaldoussoren/pyobjc";
    license = lib.licenses.mit;
    platforms = lib.platforms.darwin;
    maintainers = with lib.maintainers; [ toyboot4e ];
  };
```
