From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.fourmolu_0_18_0_0
Date: Tue, 02 Sep 2025 19:33:23 +0000
Message-ID: <437350.c3246548032@nixpkgs.nixlore.dev>
In-Reply-To: <437350@nixpkgs.nixlore.dev>
References: <437350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437350#issuecomment-3246548032
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On x86_64-linux and master:

```
% nix-build -A haskellPackages.fourmolu
/nix/store/10yxbms03hwh5drr15s19gj3lf2nnbvg-fourmolu-0.15.0.0
```

As mentioned above `haskell.packages.ghc912.fourmolu` works as well to get 0.18.0.0.

0.19.0.0 is not available on master, yet.
