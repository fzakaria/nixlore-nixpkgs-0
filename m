From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cook-cli: 0.33.0 -> 0.33.1
Date: Thu, 20 Aug 2026 12:41:38 +0000
Message-ID: <554359.r4982792817@nixpkgs.nixlore.dev>
In-Reply-To: <554359@nixpkgs.nixlore.dev>
References: <554359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554359#pullrequestreview-4982792817
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I did

```sh
nix-store -r /nix/store/w01x5fjkbdswzvd0xb101n1l8ya0ac1r-cook-cli-0.33.1 \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-update-cache.nix-community.org/' \
  --option trusted-public-keys '
  nixpkgs-update-cache.nix-community.org-1:U8d6wiQecHUPJFSqHN9GSSmNkmdiFW7GW7WNAnHW0SM=
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  '
/nix/store/w01x5fjkbdswzvd0xb101n1l8ya0ac1r-cook-cli-0.33.1/bin/cook build web
```

It worked, so LGTM

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: pinage404 <pinage404@users.noreply.github.com>
