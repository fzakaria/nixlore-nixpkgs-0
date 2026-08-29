From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-feature-combinations: 0.5.0 -> 0.7.0
Date: Sat, 29 Aug 2026 20:26:05 +0000
Message-ID: <557701.r5059113931@nixpkgs.nixlore.dev>
In-Reply-To: <557701@nixpkgs.nixlore.dev>
References: <557701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557701#pullrequestreview-5059113931
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested :

```sh
nix-store -r /nix/store/asw5w2wk8k29rirsnr4mdw6ym6clzl9d-cargo-feature-combinations-0.7.0 \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-update-cache.nix-community.org/' \
  --option trusted-public-keys '
  nixpkgs-update-cache.nix-community.org-1:U8d6wiQecHUPJFSqHN9GSSmNkmdiFW7GW7WNAnHW0SM=
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  '
/nix/store/asw5w2wk8k29rirsnr4mdw6ym6clzl9d-cargo-feature-combinations-0.7.0/bin/cargo-feature-combinations matrix --help # i see the help (matrix with the previous version)
/nix/store/asw5w2wk8k29rirsnr4mdw6ym6clzl9d-cargo-feature-combinations-0.7.0/bin/cargo-feature-combinations matrix --pretttyy # i see the error message (matrix with the previous version)
```

So, everything works as expected

LGTM

@matthiasbeyer you approved but not merged, is there any reasons ?

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: pinage404 <pinage404@users.noreply.github.com>
