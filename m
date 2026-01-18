From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stock-tui: init at 0.1.0
Date: Sun, 18 Jan 2026 05:50:45 +0000
Message-ID: <480913.rc2702143228@nixpkgs.nixlore.dev>
In-Reply-To: <480913.patch.b64ef425347b@nixpkgs.nixlore.dev>
References: <480913@nixpkgs.nixlore.dev> <480913.patch.b64ef425347b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480913#discussion_r2702143228
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stock-tui/package.nix b/pkgs/by-name/st/stock-tui/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    description = "Terminal-based stock and cryptocurrency price tracker";
> +    homepage = "https://github.com/ni5arga/stock-tui";
> +    license = lib.licenses.mit;
> +    mainProgram = "stock-tui";
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ ni5arga ];
> +  };
> +}

```suggestion
})
```
