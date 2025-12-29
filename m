From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.funsor: fix build with recent torch
Date: Mon, 29 Dec 2025 22:43:38 +0000
Message-ID: <475165.c3697692254@nixpkgs.nixlore.dev>
In-Reply-To: <475165@nixpkgs.nixlore.dev>
References: <475165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475165#issuecomment-3697692254
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> ┃ error: hash mismatch in fixed-output derivation '/nix/store/6x7fpys0lkkjcxhbjj2z035pzwsf4hw2-c5e2a48d73cad4e98058147af4090171272a44e5.patch.drv':
> ┃          specified: sha256-sB377diX+fIX9wWC9kvNU9MUaczTAi3+L5nlNL9Ml1Y=
> ┃             got:    sha256-sTR+hbJtS0Th5sIqlvB2bReEC0wnEbnB7gAiZKiqjAQ=
> ```

not sure why hash would change, content is same, does fetchpatch write url into FOD ?
