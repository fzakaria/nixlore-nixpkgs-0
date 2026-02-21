From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jxscout: init at 0.9.4
Date: Sat, 21 Feb 2026 10:55:49 +0000
Message-ID: <490238.rc2836082110@nixpkgs.nixlore.dev>
In-Reply-To: <490238.patch.3690c3a96967@nixpkgs.nixlore.dev>
References: <490238@nixpkgs.nixlore.dev> <490238.patch.3690c3a96967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490238#discussion_r2836082110
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jx/jxscout/package.nix b/pkgs/by-name/jx/jxscout/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  meta = {
> +    description = "jxscout superpowers JavaScript analysis for security researchers (free version)";
> +    homepage = "https://jxscout.app/";
> +    downloadPage = "https://github.com/francisconeves97/jxscout";
> +    changelog = "https://github.com/francisconeves97/jxscout/releases/tag/v${version}";
> +    license = lib.licenses.gpl3;
> +    mainProgram = "jxscout";
> +    maintainers = with lib.maintainers; [ katok ];

```suggestion
    platforms = lib.platforms.linux ++ lib.platforms.darwin ++ lib.platforms.windows;
    maintainers = with lib.maintainers; [ katok ];
```
From what I can tell it seems to support more then just Linux. All Dependencies exist on Windows, MacOS (The Demo shows MacOS) and Linux. The BSDs dont have support for bun yet.
