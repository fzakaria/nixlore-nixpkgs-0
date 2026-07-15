From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-feature-combinations: 0.2.3 -> 0.3.0
Date: Wed, 15 Jul 2026 11:17:01 +0000
Message-ID: <541991.r4703539557@nixpkgs.nixlore.dev>
In-Reply-To: <541991@nixpkgs.nixlore.dev>
References: <541991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541991#pullrequestreview-4703539557
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested using

```sh
nix-store -r /nix/store/6ll3bi119s8my2vw8w1l9rhcy89dxxhd-cargo-feature-combinations-0.3.0 \
                 --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-update-cache.nix-community.org/' \
                 --option trusted-public-keys '
             nixpkgs-update-cache.nix-community.org-1:U8d6wiQecHUPJFSqHN9GSSmNkmdiFW7GW7WNAnHW0SM=
             cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
             '
/nix/store/6ll3bi119s8my2vw8w1l9rhcy89dxxhd-cargo-feature-combinations-0.3.0/bin/cargo-fc clippy
```

Still works great

Reviewed-by: pinage404 <pinage404@users.noreply.github.com>
