From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-rss-feed: 1.10.2 -> 2.0.0
Date: Mon, 28 Sep 2026 22:13:30 +0000
Message-ID: <568012.r5345252039@nixpkgs.nixlore.dev>
In-Reply-To: <568012@nixpkgs.nixlore.dev>
References: <568012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568012#pullrequestreview-5345252039
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I downloaded the package
```sh
nix-store -r /nix/store/i92j5j42nf2apcnb7pq5sx9d5p75dgm8-mdbook-rss-feed-2.0.0 \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-update-cache.nix-community.org/' \
  --option trusted-public-keys '
  nixpkgs-update-cache.nix-community.org-1:U8d6wiQecHUPJFSqHN9GSSmNkmdiFW7GW7WNAnHW0SM=
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  '
```
put it in my `$PATH`
```sh
ln -s /nix/store/i92j5j42nf2apcnb7pq5sx9d5p75dgm8-mdbook-rss-feed-2.0.0/bin/mdbook-rss-feed ./
```
rebuild my book
```sh
mdbook build
```
and i see the `<category>` as expected in the `rss.xml`

LGTM, good bot !

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: pinage404 <pinage404@users.noreply.github.com>
