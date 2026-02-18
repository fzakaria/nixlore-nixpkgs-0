From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-cloud: 0.190.0 -> 0.192.0
Date: Wed, 18 Feb 2026 13:35:00 +0000
Message-ID: <490076.c3920867498@nixpkgs.nixlore.dev>
In-Reply-To: <490076@nixpkgs.nixlore.dev>
References: <490076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490076#issuecomment-3920867498
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NickCao Hi!
> 
> Here is mistake
> 
> https://github.com/NixOS/nixpkgs/blob/54089a124d9fc2d0ed4d118b80f5080a7bb51f21/pkgs/by-name/ya/yandex-cloud/sources.json#L22
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/0f9xk2awhzyf39i41ing58pjfq7yqbm1-yc.drv':
>          specified: sha256-3ihBkLR7MWxOEiUfU0yycqy5jzx9Xdte+YSOjslitzg=
>             got:    sha256-JWpmhr+z1ETFanQRusGdO4N8I8l3TpHuGo5573kSgDk=
> error: Cannot build '/nix/store/1f02qjim8jprdapi7zjw2c4xbnfx1m32-yandex-cloud-0.192.0.drv'.
> ```

Reproduced.
