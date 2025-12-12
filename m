From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-prefetch-scripts: reduce closure sizes
Date: Fri, 12 Dec 2025 15:38:51 +0000
Message-ID: <462164.c3647059043@nixpkgs.nixlore.dev>
In-Reply-To: <462164@nixpkgs.nixlore.dev>
References: <462164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462164#issuecomment-3647059043
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-build -A tests.fetchgit
/nix/store/6pdilrzjq26ay7dm5lww0mvy8rvlv190-cached-prefetch-avoids-fetch
/nix/store/gzjyh3z7vbw6s27f46g2d5f8j2qx5x51-dumb-http-signed-tag-source-salted-cplhxs9qf8ss
/nix/store/cbyvvri74kby7p42nn3w60wl7m6iclqf-fetchgit-fetch-tags-test-salted-493002kpdh9y
/nix/store/yqpdzrh8pwlrvm4kfapksqdmqm2k5qk8-leave-git-nix-source-salted-9rbkjpws5ac2
/nix/store/rjgrrnd12q7y4k10ly23crn3g66cfihi-nix-prefetch-git-no-add-path-salted-fip4l0hvz7kl
/nix/store/7a5bjfm73nbblhd9ghn4wc7kcq4p5myg-fetchgit-with-rootdir-salted-vln5rfj1nll4
/nix/store/c33d279gf689fxb0v5068p4scrwpk29r-simple-nix-source-salted-16ilp989zzpn
/nix/store/xcaxs7w6p7yysm66nigksafw4mvl8cfp-sparse-checkout-nix-source-salted-jmvj2y37h4yc
/nix/store/qp2dlvqqvmngv5vxlzghxmakffn86jjk-sparse-checkout-non-cone-nix-source-salted-ngx39655pnlz
/nix/store/vk26w00ndb3gdpzfg1q9kbi671l0zhnh-submodule-deep-source-salted-rscqv9v3vcyj
/nix/store/ajq6779bygx547k4sh32ggakfwx4df5l-submodule-leave-git-source-salted-5lih878b0adc
/nix/store/bqmck0yp7rix48r0z913nwj7x24ks92s-submodule-leave-git-deep-source-salted-nc9hvxzk9h2k
/nix/store/c1xwzs7iwcy89r75j9h6yxsndq3faxc4-submodule-simple-source-salted-nhkjn2y6sa8x
/nix/store/j740fzl
```

Tests good too.
