From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: add darwin support
Date: Thu, 11 Dec 2025 22:18:25 +0000
Message-ID: <469953.rc2612255605@nixpkgs.nixlore.dev>
In-Reply-To: <469953.patch.78d8b624b558@nixpkgs.nixlore.dev>
References: <469953@nixpkgs.nixlore.dev> <469953.patch.78d8b624b558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469953#discussion_r2612255605
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
> @@ -70,6 +72,7 @@ buildDotnetModule (finalAttrs: {
>  
>    nativeBuildInputs = [
>      copyDesktopItems
> +    icnsify
>    ];

```suggestion
  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
    icnsify
  ];
```
