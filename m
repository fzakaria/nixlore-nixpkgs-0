From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.thriftpy2: apply upstream patch to remove toml dep
Date: Tue, 16 Sep 2025 02:55:06 +0000
Message-ID: <443318.c3294659528@nixpkgs.nixlore.dev>
In-Reply-To: <443318@nixpkgs.nixlore.dev>
References: <443318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443318#issuecomment-3294659528
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`parquet` is already broken.

https://hydra.nixos.org/eval/1818555?filter=parquet&compare=1818540&full=

`flowlogs` is already broken and breaks because `parquet` is a dependency.

https://hydra.nixos.org/eval/1818555?filter=flowlogs&compare=1818540&full=
