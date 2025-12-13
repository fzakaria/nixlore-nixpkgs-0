From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] nixos/k3s: make auto-deploy-charts test standalone
Date: Sat, 13 Dec 2025 00:43:05 +0000
Message-ID: <470297.r3573983845@nixpkgs.nixlore.dev>
In-Reply-To: <470297@nixpkgs.nixlore.dev>
References: <470297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470297#pullrequestreview-3573983845
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Blocker for #470279 (#469989). Tests ran fine:
```
/nix/store/cz08xy6lpcqsxx56yn1mr515grplh8n5-vm-test-run-k3s-1.31.14+k3s1-auto-deploy-helm
/nix/store/c80ls9mhzsbkwzga357l3vr27dcds5n5-vm-test-run-k3s-1.32.10+k3s1-auto-deploy-helm
/nix/store/zrzhqq4wzpmf01hxb1xqivsb990f7rmm-vm-test-run-k3s-1.33.6+k3s1-auto-deploy-helm
/nix/store/13xhkw0jq0ni8ffk6l3pz1lp56md892m-vm-test-run-k3s-1.34.2+k3s1-auto-deploy-helm
```

Reviewed-by: maevii <maevii@users.noreply.github.com>
