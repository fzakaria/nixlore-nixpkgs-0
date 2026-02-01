From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasticscm-theme: 11.0.16.9872 -> 11.0.16.9890
Date: Sun, 01 Feb 2026 18:06:09 +0000
Message-ID: <484152.r3736357205@nixpkgs.nixlore.dev>
In-Reply-To: <484152@nixpkgs.nixlore.dev>
References: <484152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484152#pullrequestreview-3736357205
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified hash in fact does not change:

```
NIXPKGS_ALLOW_UNFREE=1 nom-build -A plasticscm-theme                                                 nix-shell-env these 2 derivations will be built:
  /nix/store/6ni1dy95scs5y7qilk3ffzmly9c8n4af-plasticscm-theme_11.0.16.9890_amd64.deb.drv
  /nix/store/ldph2p67279f9jp78yzwdalrgf0ih4sj-plasticscm-theme-11.0.16.9890.drv
this path will be fetched (1.44 MiB download, 8.57 MiB unpacked):
  /nix/store/kls9dgmmdrvnxm07zyshxm4ppw0jg2h7-dpkg-1.22.21
copying path '/nix/store/kls9dgmmdrvnxm07zyshxm4ppw0jg2h7-dpkg-1.22.21' from 'https://cache.nixos.org'
plasticscm-theme_11.0.16.9890_amd64.deb> building '/nix/store/6ni1dy95scs5y7qilk3ffzmly9c8n4af-plasticscm-theme_11.0.16.9890_amd64.deb.drv'
plasticscm-theme_11.0.16.9890_amd64.deb> structuredAttrs is enabled
plasticscm-theme_11.0.16.9890_amd64.deb>
plasticscm-theme_11.0.16.9890_amd64.deb> trying https://www.plasticscm.com/plasticrepo/stable/debian/amd64/plasticscm-theme_11.0.16.9890_amd64.deb
plasticscm-theme_11.0.16.9890_amd64.deb>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
plasticscm-theme_11.0.16.9890_amd64.deb>                                  Dload  Upload   Total   Spent    Left  Speed
plasticscm-theme_11.0.16.9890_amd64.deb>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
plasticscm-theme_11.0.16.9890_amd64.deb> 100  1045k 100  1045k   0     0 985022     0   0:00:01  0:00:01 --:--:-- 985022
error: hash mismatch in fixed-output derivation '/nix/store/6ni1dy95scs5y7qilk3ffzmly9c8n4af-plasticscm-theme_11.0.16.9890_amd64.deb.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-qxOzt+cylEt0kCKb7n+fd4Ut9R4KxYArUm9Ntxe4yVU=
error: Cannot build '/nix/store/ldph2p67279f9jp78yzwdalrgf0ih4sj-plasticscm-theme-11.0.16.9890.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4sfpvcv8rjmai110i5gwbvz3m5ivifna-plasticscm-theme-11.0.16.9890
```

Reviewed-by: mdaniels5757 <mdaniels5757@users.noreply.github.com>
