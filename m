From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql_17 (without sandbox)
Date: Sun, 05 Oct 2025 10:52:47 +0000
Message-ID: <448752.c3368967663@nixpkgs.nixlore.dev>
In-Reply-To: <448752@nixpkgs.nixlore.dev>
References: <448752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448752#issuecomment-3368967663
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@h0nIg](https://github.com/h0nIg) [b7516dd](https://github.com/NixOS/nixpkgs/commit/b7516ddb2fa10be3e3e711634c76748ba1646e21) I was able to build `postgresql_17` just fine. I got the same store-path for `jit`, but cannot reproduce your error. And indeed, it refers only to the following paths:
> 
> ```
> > nix-store -qR /nix/store/iaddlmk85rsykjpx54glm9vnzh66ixbw-postgresql-17.6-jit/
> /nix/store/0ja5daq2yay3svg6f48spyfby7pgy5bm-xgcc-14.3.0-libgcc
> /nix/store/7ndy5820h69n1pgd13viph1qjq6zhhkj-libunistring-1.3
> /nix/store/wwqyxsvmg41q5ckfvvv6wa50nwvz9dv4-libidn2-2.3.8
> /nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66
> /nix/store/6qi8skh85ci2k9gvl27nnh3kiy32qnsz-zlib-1.3.1
> /nix/store/8b9srwwmrwmh1yl613cwwj7gydl87br6-gcc-14.3.0-libgcc
> /nix/store/jwjf14rgh6ms0vn2c4qvx2b6h97cg3ps-libffi-3.5.2
> /nix/store/xp989kyfg52803fmkzbz5py35jphcpgd-gcc-14.3.0-lib
> /nix/store/yw9ks7f8sx384yw37xrsqdxn2ljw2d1y-libxml2-2.14.6
> /nix/store/nbk2z7yjm0wm29idcqhqp64b1p5hkllb-llvm-20.1.8-lib
> /nix/store/iaddlmk85rsykjpx54glm9vnzh66ixbw-postgresql-17.6-jit
> ```
> 
> Does the store-path still exist? Can you share, which files in the store-path reference these files specifically? Ideally share the affected files somewhere. Because I'm afraid I don't have a good explanation for this right now.

which version are you using?
