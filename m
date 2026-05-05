From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picocrypt-ng: 2.00 -> 2.08
Date: Tue, 05 May 2026 12:18:37 +0000
Message-ID: <513779.rc3188325201@nixpkgs.nixlore.dev>
In-Reply-To: <513779.patch.b58d8046a284@nixpkgs.nixlore.dev>
References: <513779@nixpkgs.nixlore.dev> <513779.patch.b58d8046a284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513779#discussion_r3188325201
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picocrypt-ng/package.nix b/pkgs/by-name/pi/picocrypt-ng/package.nix
> @@ -46,12 +47,14 @@ buildGoModule (finalAttrs: {
> [...]
> +    writableTmpDirAsHomeHook
>    ];
>  
>    env.CGO_ENABLED = 1;
>  
>    postInstall = ''
> -    mv $out/bin/Picocrypt $out/bin/picocrypt-ng-gui
> +    ls -lR $out

```suggestion
```
artifact from testing :)
