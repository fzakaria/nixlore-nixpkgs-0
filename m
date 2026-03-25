From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: fix eval errors due to builtins.toFile
Date: Wed, 25 Mar 2026 21:44:07 +0000
Message-ID: <503515.c4130006833@nixpkgs.nixlore.dev>
In-Reply-To: <503515@nixpkgs.nixlore.dev>
References: <503515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503515#issuecomment-4130006833
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, it worked in local testing and now I broke it again somehow. Give me a minute.
Edit: introduced a typo when copying the change (manually) between machines.

```
$ nix-instantiate -A nix-required-mounts.tests
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/5a732ydfq4w5grfznymk752nz12a89sa-nix-required-mounts-eval-nvidia-gpu-preset.drv
/nix/store/lnrrjibnpb9qmkn854sqkxhc550r9ym7-vm-test-run-nix-required-mounts.drv
```
