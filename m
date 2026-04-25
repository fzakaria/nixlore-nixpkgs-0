From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedpl: init at 2022.11.1
Date: Sat, 25 Apr 2026 02:00:07 +0000
Message-ID: <495872.rc3141115254@nixpkgs.nixlore.dev>
In-Reply-To: <495872@nixpkgs.nixlore.dev>
References: <495872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495872#discussion_r3141115254
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedpl/package.nix b/pkgs/by-name/on/onedpl/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    extraArgs = [ "--version-regex 'oneDPL-(.*)-release'" ];
> +  };
> +
> +  meta = {
> +    changelog = "https://github.com/uxlfoundation/oneDPL/releases/tag/oneDPL-${finalAttrs.version}-release";
> +    description = "oneAPI DPC++ Library (oneDPL)";
> +    homepage = "http://uxlfoundation.github.io/oneDPL";
> +    license = lib.licenses.asl20;

```suggestion
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ arunoruto ];
```
