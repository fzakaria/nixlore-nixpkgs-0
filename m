From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: fix darwin build
Date: Thu, 14 May 2026 12:46:15 +0000
Message-ID: <519887.r4290014822@nixpkgs.nixlore.dev>
In-Reply-To: <519887@nixpkgs.nixlore.dev>
References: <519887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519887#pullrequestreview-4290014822
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am able to substitute `notmuch` from cache.nixos.org just fine, suggesting it does not fail.

With nixpkgs 6a39eca306598a3ed2ae06f2f9230233c416aa91, `nix-build -A notmuch` gives me a `/nix/store/zvvhjngwryk8673p8bw2nwqkn95xgsn8-notmuch-0.40` from cache.nixos.org:

```
❯ curl https://cache.nixos.org/zvvhjngwryk8673p8bw2nwqkn95xgsn8.narinfo
StorePath: /nix/store/zvvhjngwryk8673p8bw2nwqkn95xgsn8-notmuch-0.40
URL: nar/00rgkd3nbn4n4ilsfg0nzhijnvdracqsrf4dq91kdpa1c36lrmmn.nar.xz
Compression: xz
FileHash: sha256:00rgkd3nbn4n4ilsfg0nzhijnvdracqsrf4dq91kdpa1c36lrmmn
FileSize: 175564
NarHash: sha256:0sgb9k4asfs6x957nznp6sycbdyvidk9ax547n7s196ykk6b2hzq
NarSize: 729656
References: 02ir08slrmc29zk4jjhzw6ljiyj9f54x-glib-2.86.3 5is71jsmvyy20hsyy95silyf8zksh070-talloc-2.4.4 5y6cp247hspkqa7pp6cbc4540ygx0249-git-2.53.0 76yjjqrinp4c517w7cbqkq0fmq0bn2cv-sfsexp-1.4.1 f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9 kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12 l6zxy34cqa8pqgx2xkg31hw5ldp0snvm-gmime-3.2.15 l7m1shyp6zm26pz8lrjwc9mmzf5hd0b1-ruby-3.4.9 wmshrk9ni369j8h7dd9hmmmsxjy3yxrg-xapian-1.4.31 y232hw0pamh3zsmjf8ilfyq2ichnzv6q-gettext-1.0 zvvhjngwryk8673p8bw2nwqkn95xgsn8-notmuch-0.40
Deriver: dp8g914912hr1mbg7slgi6f7symwycq0-notmuch-0.40.drv
Sig: cache.nixos.org-1:NwEuWfu0I2SuZXHlAlqCGt76PPRgguJQTK/753BhHmXi3RmYPiL/B8bHHqlzaEz3+NCKAA+lmY41c7jh+erSBA==
```

Are you certain this fix is (still) necessary?
