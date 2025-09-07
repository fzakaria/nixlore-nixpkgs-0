From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve-utils: Add attr for fixups on the resholved derivation
Date: Sun, 07 Sep 2025 17:20:26 +0000
Message-ID: <439997.rc2328772278@nixpkgs.nixlore.dev>
In-Reply-To: <439997.patch.9bbf270466e4@nixpkgs.nixlore.dev>
References: <439997@nixpkgs.nixlore.dev> <439997.patch.9bbf270466e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439997#discussion_r2328772278
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve-utils.nix b/pkgs/development/misc/resholve/resholve-utils.nix
> @@ -286,6 +287,8 @@ rec {
>          # LOGLEVEL="INFO";
>          preFixup = phraseSolutions solutions unresholved;
>  
> +        postFixup = postFixupResholved;

```suggestion
        postFixup = postResholve;
```
