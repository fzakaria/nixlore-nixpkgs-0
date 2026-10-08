From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: 3.2.4 -> 3.3.1
Date: Thu, 08 Oct 2026 16:07:38 +0000
Message-ID: <571272.rc4221339802@nixpkgs.nixlore.dev>
In-Reply-To: <571272.patch.032dcde4fa54@nixpkgs.nixlore.dev>
References: <571272@nixpkgs.nixlore.dev> <571272.patch.032dcde4fa54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571272#discussion_r4221339802
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
> @@ -46,6 +46,7 @@ python.pkgs.buildPythonApplication rec {
>        uvicorn
>        rapidocr
>      ]
> +    ++ [ finalAttrs.passthru.immich-models ]

```suggestion
      finalAttrs.passthru.immich-models
    ]
```
or use parentheses to actually limit the scope of `with`
