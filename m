From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.postgresql: 5.2.0 -> 5.4.0
Date: Tue, 26 May 2026 19:08:01 +0000
Message-ID: <445627.c4547713310@nixpkgs.nixlore.dev>
In-Reply-To: <445627@nixpkgs.nixlore.dev>
References: <445627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445627#issuecomment-4547713310
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is blocked because recent versions of `ocamlPackages.postgresql` depend on `dune-compiledb` (see https://github.com/mmottl/postgresql-ocaml/blob/2016e29dbed31a7fb3da80838e2ed3c31f5ec4d1/dune-project#L30). Could you create a PR to update the dependencies?
