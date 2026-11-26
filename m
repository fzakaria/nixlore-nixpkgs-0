From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] freqtrade: init at 2026.10, init module
Date: Thu, 26 Nov 2026 21:22:21 +0000
Message-ID: <540082.c7203661318@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082#issuecomment-7203661318
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merge conflict resolved in https://github.com/NixOS/nixpkgs/compare/07cb9968f95d5191676c989e2e50e53219b56b49...e9bfd86749d8e3915d5aa56586394e3199043739
```sh
$ git range-diff 14a68c504879b0661e86e96e96b10143b9cf2467^..07cb9968f95d5191676c989e2e50e53219b56b49 a37971eb28d7cb03e7e36634874442b522347f23^..e9bfd86749d8e3915d5aa56586394e3199043739
 1:  14a68c504879 =  1:  a37971eb28d7 maintainers: add n0099
 2:  cf9310c2750e =  2:  f00c222aa9a0 python3Packages.ast-comments: init at 1.3.0
 3:  1b6c434479a4 =  3:  3c3bf412b2e6 python3Packages.pycoingecko: init at 3.2.0
 4:  7ecf935c66f2 =  4:  24c03ed1be64 ta-lib: 0.7.1 -> 0.8.3
 5:  3aa863ce8cd1 =  5:  b2d512c6bc35 python3Packages.ta-lib: init at 0.8.3
 6:  e5d82587c7ed =  6:  5e50d1efc0d5 python3Packages.ccxt: init at 4.5.92
 7:  df6fd5fe85c2 =  7:  443bcb2b8de9 freqtrade: init at 2026.10
 8:  7873a652e984 =  8:  5d4a0c45271e python3Packages.datasieve: init at 0.1.9
 9:  97865a6826e6 !  9:  29271d6e0f17 python3Packages.stable-baselines3-contrib: init at 2.9.0
    @@ pkgs/top-level/python-packages.nix: self: super: with self; {

     +  stable-baselines3-contrib = callPackage ../development/python-modules/stable-baselines3-contrib { };
     +
    -   stac-validator = callPackage ../development/python-modules/stac-validator { };
    +   stac-valid = callPackage ../development/python-modules/stac-valid { };
      
        stack-data = callPackage ../development/python-modules/stack-data { };
10:  f5d0512d1dad = 10:  9818592c5759 xgboost: 3.0.5 -> 3.3.0
11:  a3346e9239c3 = 11:  3722f2311b95 freqtrade: add params for requiring `optional-dependencies` of `pyproject.toml`
12:  07cb9968f95d = 12:  e9bfd86749d8 nixos/freqtrade: init module
```
