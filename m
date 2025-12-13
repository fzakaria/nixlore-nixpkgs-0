From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] nixos/k3s: make auto-deploy-charts test standalone
Date: Sat, 13 Dec 2025 00:43:19 +0000
Message-ID: <470296.r3573983979@nixpkgs.nixlore.dev>
In-Reply-To: <470296@nixpkgs.nixlore.dev>
References: <470296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470296#pullrequestreview-3573983979
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Blocker for #470278 (#469989). Tests ran fine:
```
/nix/store/0wkwcbwwg9drx3v54b2bkk1wxdrl3n43-vm-test-run-k3s-1.30.14+k3s2-auto-deploy-helm
/nix/store/qwfp63b9m1av029504x1668slfilpbw8-vm-test-run-k3s-1.31.11+k3s1-auto-deploy-helm
/nix/store/lpk273ka3awr9j0is315kmniv41ci80d-vm-test-run-k3s-1.32.7+k3s1-auto-deploy-helm
/nix/store/dvv5x0hls4pl74mixpyl375vmzfxyrqj-vm-test-run-k3s-1.33.3+k3s1-auto-deploy-helm
```

Reviewed-by: maevii <maevii@users.noreply.github.com>
