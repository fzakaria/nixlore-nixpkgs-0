From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: floorp-bin (aarch64-linux)
Date: Wed, 17 Sep 2025 07:34:59 +0000
Message-ID: <443626.c3301685793@nixpkgs.nixlore.dev>
In-Reply-To: <443626@nixpkgs.nixlore.dev>
References: <443626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443626#issuecomment-3301685793
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also get this error but on x86_64-linux, and with a different hash:

```console
$ nix build github:nixos/nixpkgs/nixos-unstable-small#floorp-bin
error: hash mismatch in fixed-output derivation '/nix/store/w66d6lf9jb5ngx92dszyjakawa9c9rkg-floorp-linux-amd64.tar.xz.drv':
        likely URL: https://github.com/Floorp-Projects/Floorp/releases/download/v12.1.4/floorp-linux-amd64.tar.xz
         specified: sha256-hqXYalLzd4yj07eyUMPjaCCreSIy6N2M1EglhunB8vE=
            got:    sha256-JKLy05VpLcQgKLtMBq5aNY68xnqxKpaPo0DZM4utY0E=
error: 1 dependencies of derivation '/nix/store/br7mmfznwxgbc67lmm3fn4bjqlr9pfmi-floorp-bin-unwrapped-12.1.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fv50xbripwcjypjs0b0kk3hlvjfal91r-floorp-bin-12.1.4.drv' failed to build
```
