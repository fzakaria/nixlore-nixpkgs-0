From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTest no longer evaluates in 25.11
Date: Wed, 03 Dec 2025 16:52:54 +0000
Message-ID: <467522.c3607822680@nixpkgs.nixlore.dev>
In-Reply-To: <467522@nixpkgs.nixlore.dev>
References: <467522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467522#issuecomment-3607822680
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is clean repro: https://github.com/NorfairKing/bevel/pull/11

```
nix build github:NorfairKing/bevel/nixos-25.11#checks.x86_64-linux.nixos-module-test 
```

Here are the logs:

```
https://staging.nix-ci.com/gh:NorfairKing:bevel/nixos-25.11/b4de00398516d9838dd69337299bc00e7131d02d/caa2ef37-ca91-4446-b67e-d6098708bb8c
```
