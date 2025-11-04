From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-commander: 8.0.4 -> 8.0.5
Date: Tue, 04 Nov 2025 13:57:46 +0000
Message-ID: <456317.c3486141420@nixpkgs.nixlore.dev>
In-Reply-To: <456317@nixpkgs.nixlore.dev>
References: <456317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456317#issuecomment-3486141420
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nom build -L ~/nixpkgs#legacyPackages.{x86_64-linux,aarch64-linux,x86_64-darwin,aarch64-darwin}.matrix-commander --json | jq                                Finished at 13:56:56 after 1s
[
  {
    "drvPath": "/nix/store/2nqqlpdf7dgr5n7ss05bj2rz9cryzh48-matrix-commander-8.0.5.drv",
    "outputs": {
      "out": "/nix/store/ysxzzz7hc3937b2yxpa53hdvnzpvap5h-matrix-commander-8.0.5"
    }
  },
  {
    "drvPath": "/nix/store/7r0gzg4h4yp9pkmx1llf1gk654f5v8yv-matrix-commander-8.0.5.drv",
    "outputs": {
      "out": "/nix/store/2vd68baj705kapnjl24ngqxm4g5w0a91-matrix-commander-8.0.5"
    }
  },
  {
    "drvPath": "/nix/store/if09w7ky91yfq5014vxz6x3fdbb8c2wr-matrix-commander-8.0.5.drv",
    "outputs": {
      "out": "/nix/store/nsgr36fq15frgxnfy1w2b4d93242aq7r-matrix-commander-8.0.5"
    }
  },
  {
    "drvPath": "/nix/store/x2jgll94ji3zxqpssbw83j4678337cfm-matrix-commander-8.0.5.drv",
    "outputs": {
      "out": "/nix/store/caq0mcx3vb7fcy3g2wl35pzk38q193ky-matrix-commander-8.0.5"
    }
  }
]
```

I just manually built it on all 4 platforms after temporarily marking `olm` as not insecure and it succeeded 👍
