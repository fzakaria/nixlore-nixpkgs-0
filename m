From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpaw: fix darwin build
Date: Wed, 03 Sep 2025 16:26:14 +0000
Message-ID: <439784.c3249939997@nixpkgs.nixlore.dev>
In-Reply-To: <439784@nixpkgs.nixlore.dev>
References: <439784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439784#issuecomment-3249939997
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, it didn't work:
```sh
       > ld: unknown option: -rpath=/nix/store/m78pi726x8mgn144lnfj7bsjv20a4437-libxc-6.2.2/lib
```
