From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icecream-sundae: init at v1.1.0
Date: Thu, 31 Jul 2025 02:31:10 +0000
Message-ID: <426953.rc2244215277@nixpkgs.nixlore.dev>
In-Reply-To: <426953.patch.d96642705c7e@nixpkgs.nixlore.dev>
References: <426953@nixpkgs.nixlore.dev> <426953.patch.d96642705c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426953#discussion_r2244215277
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icecream-sundae/package.nix b/pkgs/by-name/ic/icecream-sundae/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    homepage = "https://github.com/JPEWdev/icecream-sundae/";
> +    changelog = "https://github.com/JPEWdev/icecream-sundae/releases/tag/${finalAttrs.src.tag}";
> +    license = licenses.gpl2Plus;
> +    mainProgram = "icecream-sundae";
> +    maintainers = with lib.maintainers; [
> +      x-zvf
> +    ];
> +  };

```suggestion
  meta = {
    description = "TUI for monitoring icecream clusters";
    homepage = "https://github.com/JPEWdev/icecream-sundae/";
    changelog = "https://github.com/JPEWdev/icecream-sundae/releases/tag/${finalAttrs.src.tag}";
    license = lib.licenses.gpl2Plus;
    mainProgram = "icecream-sundae";
    maintainers = with lib.maintainers; [
      x-zvf
    ];
  };
```
