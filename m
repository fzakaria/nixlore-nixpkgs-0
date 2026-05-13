From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghui: vendor package-lock.json and auto-regenerate via nix-update
Date: Wed, 13 May 2026 16:44:05 +0000
Message-ID: <518359.c4443292629@nixpkgs.nixlore.dev>
In-Reply-To: <518359@nixpkgs.nixlore.dev>
References: <518359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518359#issuecomment-4443292629
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the error was:

```
error: build of '/nix/store/absqji1zcza19h8v9fghj428zs82k50k-ghui-0.4.6-npm-deps.drv' on 'ssh://eu.nixbuild.net' failed: hash mismatch in fixed-output derivation '/nix/store/absqji1zcza19h8v9fghj428zs82k50k-ghui-0.4.6-npm-deps.drv':
         specified: sha256-ptYXwk1LPd4qQxHaXGZvZ67t5ET9GMfiKRNVNhKL60A=
            got:    sha256-py8KxiqfKjmzeLU/3JFIQlMb6DD4JoU30CQ3LqDVthQ=
```

so... it's _yet another_ hash? Why does this keep changing?
