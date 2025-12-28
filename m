From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode.js-debug: init at 1.105.0
Date: Sun, 28 Dec 2025 18:20:32 +0000
Message-ID: <472736.rc2649851609@nixpkgs.nixlore.dev>
In-Reply-To: <472736.rc2649841531@nixpkgs.nixlore.dev>
References: <472736@nixpkgs.nixlore.dev> <472736.rc2649841531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472736#discussion_r2649851609
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode.js-debug/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode.js-debug/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +      nodejs
> +      nodejs.python
> +      npmHooks.npmConfigHook
> +    ]
> +    ++ lib.optionals (!stdenv.isDarwin) [
> +      pkg-config
> +      libsecret
> +    ]

fixed
