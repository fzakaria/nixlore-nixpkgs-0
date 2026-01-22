From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.dataframe: pin to 0.3.3.6
Date: Thu, 22 Jan 2026 21:33:26 +0000
Message-ID: <479504.c3786787878@nixpkgs.nixlore.dev>
In-Reply-To: <479504@nixpkgs.nixlore.dev>
References: <479504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479504#issuecomment-3786787878
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build` works locally, but CI fails: 

```
error: path '/nix/store/2cbfnbg8kcc9kksakkv086pwjgdxawza-cabal2nix-dataframe-0.3.3.6.drv' is not valid
```

I reran the regenerate script and everything. 

Also, since this is an older version than what is on Stackage or Hackage, should I name it `dataframe_0_3_3_6`?
