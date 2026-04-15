From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtcat: init at 0.1.3
Date: Wed, 15 Apr 2026 15:23:08 +0000
Message-ID: <510235.c4253310237@nixpkgs.nixlore.dev>
In-Reply-To: <510235@nixpkgs.nixlore.dev>
References: <510235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510235#issuecomment-4253310237
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey fab,

my nixpkgs-review fails on: 
```
error: hash mismatch in fixed-output derivation '/nix/store/m76kmrl3m5yzj4aacj8q2rsnanzzrkls-b7e2d319147842dfe7246a512a7a2a6aade6d192.patch.drv':
           likely URL: (unknown)
            specified: sha256-4qGeEqt8/QFisodYbuv1AwcWgd77JSeW8va3NMi/4kE=
                  got: sha256-5XFKgL7+xSs3entwEJMpaa3EgQefPAmkHs5zGDBFasM=
```

also, you're failing CI (nixpkgs-vet) on:
       >   Please enable `strictDeps = true;` in pkgs/by-name/jf/jfr-converter/package.nix.
       >  (NPV-164)
       >   Please enable `__structuredAttrs = true;` in pkgs/by-name/jf/jfr-converter/package.nix.
       >  (NPV-166)

see https://github.com/NixOS/nixpkgs/pull/509970 and https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-strictDeps :)
