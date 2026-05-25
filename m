From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains-toolbox: add fabiob as maintainer
Date: Mon, 25 May 2026 11:16:50 +0000
Message-ID: <523794.rc3297806850@nixpkgs.nixlore.dev>
In-Reply-To: <523794.patch.e15c9e3344c5@nixpkgs.nixlore.dev>
References: <523794@nixpkgs.nixlore.dev> <523794.patch.e15c9e3344c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523794#discussion_r3297806850
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetbrains-toolbox/package.nix b/pkgs/by-name/je/jetbrains-toolbox/package.nix
> @@ -19,7 +19,7 @@ let
>      homepage = "https://www.jetbrains.com/toolbox-app";
>      license = lib.licenses.unfree;
>      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> -    maintainers = with lib.maintainers; [ ners ];
> +    maintainers = with lib.maintainers; [ ners fabiob ];

@fabiob please fixup the formatting
```suggestion
    maintainers = with lib.maintainers; [
      ners
      fabiob
    ];
```
