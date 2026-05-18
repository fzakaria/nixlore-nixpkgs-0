From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Mon, 18 May 2026 10:17:46 +0000
Message-ID: <453557.rc3258082137@nixpkgs.nixlore.dev>
In-Reply-To: <453557.rc3255526158@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev> <453557.rc3255526158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r3258082137
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/account-utils/package.nix b/pkgs/by-name/ac/account-utils/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    changelog = "https://github.com/thkukuk/account-utils/releases/tag/${finalAttrs.src.tag}";
> +    license =
> +      with lib.licenses;
> +      OR [
> +        gpl2Only
> +        lgpl21Only
> +        bsd2
> +      ];

https://github.com/search?q=repo%3Athkukuk%2Faccount-utils+SPDX-License-Identifier&type=code&p=1

```suggestion
      with lib.licenses;
      OR [
        gpl2Plus
        lgpl21Plus
        bsd2
      ];
```
