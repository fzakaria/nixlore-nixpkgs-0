From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asphalt: init at 2.0.2
Date: Sun, 05 Apr 2026 20:49:12 +0000
Message-ID: <506404.rc3037338993@nixpkgs.nixlore.dev>
In-Reply-To: <506404.patch.2d69846ce83b@nixpkgs.nixlore.dev>
References: <506404@nixpkgs.nixlore.dev> <506404.patch.2d69846ce83b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506404#discussion_r3037338993
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asphalt/package.nix b/pkgs/by-name/as/asphalt/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +      [Tarmac](https://github.com/Roblox/Tarmac).
> +    '';
> +    homepage = "https://github.com/jackTabsCode/asphalt";
> +    changelog = "https://github.com/jackTabsCode/asphalt/releases/tag/v${finalAttrs.version}";
> +    downloadPage = "https://github.com/jackTabsCode/asphalt/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    mainProgram = "asphalt";
> +    platforms = lib.platforms.unix;

```suggestion
```
