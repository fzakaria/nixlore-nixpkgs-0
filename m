From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playit-agent: init at 0.16.3
Date: Sun, 19 Oct 2025 08:04:41 +0000
Message-ID: <453451.rc2442895224@nixpkgs.nixlore.dev>
In-Reply-To: <453451.patch.a4bbc208bd71@nixpkgs.nixlore.dev>
References: <453451@nixpkgs.nixlore.dev> <453451.patch.a4bbc208bd71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453451#discussion_r2442895224
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playit-agent/package.nix b/pkgs/by-name/pl/playit-agent/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    homepage = "https://playit.gg";
> +    changelog = "https://github.com/playit-cloud/playit-agent/releases/tag/v${finalAttrs.version}";
> +    license = with lib.licenses; [
> +      bsd2
> +    ];
> +    maintainers = with lib.maintainers; [
> +      maxicode
> +    ];

Write in one line is better.  
```suggestion
    license = lib.licenses.bsd2;
    maintainers = with lib.maintainers; [ maxicode ];
```
