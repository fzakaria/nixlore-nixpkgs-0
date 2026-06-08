From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokscale: 2.0.26 -> 4.0.4
Date: Mon, 08 Jun 2026 22:30:30 +0000
Message-ID: <526386.c4654109606@nixpkgs.nixlore.dev>
In-Reply-To: <526386@nixpkgs.nixlore.dev>
References: <526386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526386#issuecomment-4654109606
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# :heavy_check_mark: x86_64-linux
```
❯ nix build github:r-ryantm/nixpkgs/0a67b26abf9291ad1f4fba1139f79ea92d351274#tokscale

❯ lt --follow-symlinks result                                                                                                                                                        result -> /nix/store/6h87gnwxx4vl068cfc0i86pln53gkfi2-tokscale-3.0.0
└──  bin
    └── 󰡯 tokscale

❯ ./result/bin/tokscale --version
tokscale 3.0.0

❯ ./result/bin/tokscale tui
<works>
```
:+1:
