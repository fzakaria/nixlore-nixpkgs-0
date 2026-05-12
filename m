From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] foundry: 1.5.1 -> 1.7.0
Date: Tue, 12 May 2026 09:53:29 +0000
Message-ID: <519307.rc3225412424@nixpkgs.nixlore.dev>
In-Reply-To: <519307.patch.c8310e46bf61@nixpkgs.nixlore.dev>
References: <519307@nixpkgs.nixlore.dev> <519307.patch.c8310e46bf61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519307#discussion_r3225412424
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foundry/package.nix b/pkgs/by-name/fo/foundry/package.nix
> @@ -5,25 +5,29 @@
> [...]
> -    hash = "sha256-dMYuv5noIn86WuUJkUixnoNGLgByacung/TBU+EYhUw=";
> +    hash = "sha256-UCaBo4hMStmh79UiyYu7vEO7UtrvwJshe4PTMkqZV0w=";
>    };
>  
> -  cargoHash = "sha256-+5RLCkAQR8UepdUIsq1FnQmjKMg7YNC1Sxu0CVpWcnc=";
> +  cargoHash = "sha256-iAWUEVgOgn2Zw9fINxyH9Bynh+flzCY40YFGoVLgG8k=";
>  
>    nativeBuildInputs = [

Can you add this above? It's required for new packages and we update the old ones if we can:

```
strictDeps = true;
```
