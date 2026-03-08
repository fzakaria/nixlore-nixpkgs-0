From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faiss: 1.13.2 -> 1.14.1
Date: Sun, 08 Mar 2026 13:47:16 +0000
Message-ID: <497001.c4019084494@nixpkgs.nixlore.dev>
In-Reply-To: <497001@nixpkgs.nixlore.dev>
References: <497001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497001#issuecomment-4019084494
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: hash mismatch in fixed-output derivation '/nix/store/5rj1q39wxliv2958h52lmix8saiyy1ng-source.drv':
>            likely URL: (unknown)
>             specified: sha256-+7BgxSvVEqdwT3fGqK62nysFLZMpLXeQwVXcvP9pgqQ=
>                   got: sha256-p1YncYUUxld9iwFXXZ+lTxYgku8l+/K6dbxZx2EcJ6k=
>         expected path: /nix/store/jnhw1dbd3hbyj856alqyiapr16akq3qx-source
>              got path: /nix/store/wqfd8znin27zn4apki4pzsq10d3hk66v-source
> ```
> 
> on x86_64-linux

They might have force-pushed the tag...
Opened https://github.com/NixOS/nixpkgs/pull/497905.
