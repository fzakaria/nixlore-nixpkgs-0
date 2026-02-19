From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picoclaw: init at 0.2.0
Date: Thu, 19 Feb 2026 22:03:11 +0000
Message-ID: <492249.rc2830378006@nixpkgs.nixlore.dev>
In-Reply-To: <492249.patch.6a59f2c189c2@nixpkgs.nixlore.dev>
References: <492249@nixpkgs.nixlore.dev> <492249.patch.6a59f2c189c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492249#discussion_r2830378006
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picoclaw/package.nix b/pkgs/by-name/pi/picoclaw/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    description = "Ultra-lightweight AI assistant daemon written in Go";
> +    homepage = "https://github.com/sipeed/picoclaw";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ manfredmacx ];
> +    mainProgram = "picoclaw";
> +    platforms = lib.platforms.linux;
> +  };
> +}

```suggestion
})
```
