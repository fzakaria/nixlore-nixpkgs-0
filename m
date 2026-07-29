From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mkl-gnulibs: a variant of mkl linked against GNU OpenMP
Date: Wed, 29 Jul 2026 16:36:39 +0000
Message-ID: <539283.r4810681919@nixpkgs.nixlore.dev>
In-Reply-To: <539283@nixpkgs.nixlore.dev>
References: <539283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539283#pullrequestreview-4810681919
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very much not an expert in this, some thoughts nonetheless

I feel like this may belong inside the `mkl` package itself as an option, like `mkl.override { threading = "gnu"; }`, `{ enableGnuOpenmp = true; }` or something like that.
