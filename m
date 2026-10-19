From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.metal-toolchain: init at 32023.921
Date: Mon, 19 Oct 2026 15:32:59 +0000
Message-ID: <556193.r5573969552@nixpkgs.nixlore.dev>
In-Reply-To: <556193@nixpkgs.nixlore.dev>
References: <556193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556193#pullrequestreview-5573969552
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Great stuff

https://github.com/user-attachments/assets/041e8864-c2fd-4b90-9493-c53eacf58ce3

Man pages also works when I run:
```sh
MANPATH=/nix/store/lwjnp5wgdxg2k4yayr02m1mn7a4sfgdi-metal-toolchain-32023.921/share/man man metal
```
Update script worked when I ran:
```sh
nix-shell maintainers/scripts/update.nix --argstr package darwin.metal-toolchain
```

Reviewed-by: DimitarNestorov <DimitarNestorov@users.noreply.github.com>
