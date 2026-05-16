From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipcat: mark broken on darwin
Date: Sat, 16 May 2026 16:32:30 +0000
Message-ID: <520984.rc3253121776@nixpkgs.nixlore.dev>
In-Reply-To: <520984.patch.04f7cec7bcd6@nixpkgs.nixlore.dev>
References: <520984@nixpkgs.nixlore.dev> <520984.patch.04f7cec7bcd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520984#discussion_r3253121776
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clipcat/package.nix b/pkgs/by-name/cl/clipcat/package.nix
> @@ -55,6 +55,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        xrelkd
>        bot-wxt1221
>      ];
> +    broken = stdenv.isDarwin;

```suggestion
    broken = stdenv.hostPlatform.isDarwin;
```
