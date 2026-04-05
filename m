From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asphalt: init at 2.0.2
Date: Sun, 05 Apr 2026 20:50:29 +0000
Message-ID: <506404.rc3037340089@nixpkgs.nixlore.dev>
In-Reply-To: <506404.patch.2d69846ce83b@nixpkgs.nixlore.dev>
References: <506404@nixpkgs.nixlore.dev> <506404.patch.2d69846ce83b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506404#discussion_r3037340089
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asphalt/package.nix b/pkgs/by-name/as/asphalt/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    description = "An assets-as-files tool for Roblox";
> +    longDescription = ''
> +      Asphalt is a command line tool used to upload assets to Roblox
> +      and easily reference them in code.  It's a modern alternative to
> +      [Tarmac](https://github.com/Roblox/Tarmac).
> +    '';
> +    homepage = "https://github.com/jackTabsCode/asphalt";
> +    changelog = "https://github.com/jackTabsCode/asphalt/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/jackTabsCode/asphalt/releases/tag/${finalAttrs.src.tag}";
```
