From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] foks: 0.1.7 -> 0.1.8; dedup
Date: Mon, 15 Jun 2026 07:13:45 +0000
Message-ID: <531897.c4705433987@nixpkgs.nixlore.dev>
In-Reply-To: <531897@nixpkgs.nixlore.dev>
References: <531897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531897#issuecomment-4705433987
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix build -f . pkgsCross.aarch64-multiplatform.foks{,-server} --no-link --print-out-paths
/nix/store/zljxppxqmlrjsw03m8520agjssi40cl0-foks-aarch64-unknown-linux-gnu-0.1.8
/nix/store/f7qxn0lzdn4jv6cfaw9kmnd8g7hqm16m-foks-server-aarch64-unknown-linux-gnu-0.1.8
```
