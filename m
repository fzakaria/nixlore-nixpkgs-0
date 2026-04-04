From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boomerang: migrate to by-name, modernize derivation
Date: Sat, 04 Apr 2026 14:48:26 +0000
Message-ID: <506637.rc3035660566@nixpkgs.nixlore.dev>
In-Reply-To: <506637.patch.3f3c35a6fb2d@nixpkgs.nixlore.dev>
References: <506637@nixpkgs.nixlore.dev> <506637.patch.3f3c35a6fb2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506637#discussion_r3035660566
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boomerang/package.nix b/pkgs/by-name/bo/boomerang/package.nix
> @@ -34,10 +33,10 @@ stdenv.mkDerivation rec {
>      cmake
>      bison
>      flex
> -    wrapQtAppsHook
> +    libsForQt5.wrapQtAppsHook
>    ];
>    buildInputs = [

```suggestion
    libsForQt5.wrapQtAppsHook
];

buildInputs = [
```
