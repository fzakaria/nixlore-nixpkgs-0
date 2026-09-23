From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service: 1.24.0 -> 1.25.1
Date: Wed, 23 Sep 2026 21:16:21 +0000
Message-ID: <566037.c5803065806@nixpkgs.nixlore.dev>
In-Reply-To: <566037@nixpkgs.nixlore.dev>
References: <566037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566037#issuecomment-5803065806
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Weird, on `aarch64-linux` I get:
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/mq2c029zjlc6h4jc8788c8h7a7fnqgxg-matrix-authentication-service-pnpm-deps.drv':
>            likely URL: (unknown)
>             specified: sha256-0uUmIwsKaQO2iv9UIzatO23XFGFGrEfUqEbYHyHyTj8=
>                   got: sha256-b52wNzVFfgsNiStYvOk6A9YXswoXoLWg3KEKiOldfws=
>         expected path: /nix/store/xpzczn228vdvbh1v7zz8rv7l8k222dkx-matrix-authentication-service-pnpm-deps
>              got path: /nix/store/4h1sf77psk7z1mhyj43xd3n0q9ih972x-matrix-authentication-service-pnpm-deps
> ```

Reproduced, yet I'm getting

```
error: hash mismatch in fixed-output derivation '/nix/store/mq2c029zjlc6h4jc8788c8h7a7fnqgxg-matrix-authentication-service-pnpm-deps.drv':
         specified: sha256-0uUmIwsKaQO2iv9UIzatO23XFGFGrEfUqEbYHyHyTj8=
            got:    sha256-gXefAhcYqyL+J/mOJ6/CEq6WvWKOY7kA0JPXUIRzNl4=
```
