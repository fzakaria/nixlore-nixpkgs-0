From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Fri, 19 Sep 2025 12:15:04 +0000
Message-ID: <444225.c3311968001@nixpkgs.nixlore.dev>
In-Reply-To: <444225@nixpkgs.nixlore.dev>
References: <444225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444225#issuecomment-3311968001
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Have see mismatch hash :

```
┃        For full logs, run:
┃          nix log /nix/store/hyqkmmdvy3h2cf10f715vvrc0i80hl4b-python3.12-duckdb-1.4.0.drv
┃ error: hash mismatch in fixed-output derivation '/nix/store/plv0464mjm3v1fnqcvzbb7f89b7cg7r9-source.drv':
┃          specified: sha256-s3whsNYqS7hsqvWX73E8KbDMUZTGWLgeqmN08tXPkwE=
┃             got:    sha256-nLccJlFnnVTpamph2oIaMxRD5ljrw6GlCnnTx7LfrO0=
```

Best Regards
