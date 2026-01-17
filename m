From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stock-tui: init at 0.1.0
Date: Sat, 17 Jan 2026 22:22:23 +0000
Message-ID: <480913.rc2701742380@nixpkgs.nixlore.dev>
In-Reply-To: <480913.patch.b64ef425347b@nixpkgs.nixlore.dev>
References: <480913@nixpkgs.nixlore.dev> <480913.patch.b64ef425347b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480913#discussion_r2701742380
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stock-tui/package.nix b/pkgs/by-name/st/stock-tui/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "terminal based stock and crypto price tracker";
> +    homepage = "https://github.com/ni5arga/stock-tui";
> +    license = licenses.mit;
> +    mainProgram = "stock-tui";
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ ni5arga ];

```suggestion
  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Real-time stock and cryptocurrency tracker";
    homepage = "https://github.com/ni5arga/stock-tui";
    license = lib.licenses.mit;
    mainProgram = "stock-tui";
    platforms = lib.platforms.unix;
    maintainers = with lib.maintainers; [ ni5arga ];
```
