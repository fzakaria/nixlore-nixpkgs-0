From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.13-optuna-4.5.0: Build tests fail
Date: Wed, 24 Sep 2025 11:48:21 +0000
Message-ID: <444092.c3328025325@nixpkgs.nixlore.dev>
In-Reply-To: <444092@nixpkgs.nixlore.dev>
References: <444092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444092#issuecomment-3328025325
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On commit 8d4ddb1 I get
```
$ nix-instantiate -A python313.pkgs.optuna               
/nix/store/vbc0kzhz1n60zap0hgbriz67j6l1c06d-python3.13-optuna-4.5.0.drv
```
which doesn't correspond to what's in your build log and this package also builds fine.
Please specify how to reproduce this. For example, is this somehow related to CUDA?
