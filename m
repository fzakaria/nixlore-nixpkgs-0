From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdxgen: 11.10.0 -> 13.0.1; add ngi team & basic tests
Date: Mon, 31 Aug 2026 15:38:43 +0000
Message-ID: <558435.c5480687121@nixpkgs.nixlore.dev>
In-Reply-To: <558435@nixpkgs.nixlore.dev>
References: <558435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558435#issuecomment-5480687121
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried [running `nixpkgs-review-gha`](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/33408622569), but it failed with:

```shellSession
error: hash mismatch in fixed-output derivation '/nix/store/fil3i7cws1jbc3q84dfjskj9qp47d1w8-cdxgen-pnpm-deps.drv':
         specified: sha256-9YHeEXqyQElYKqo2QHZ+I8ljluWn0RzfhxpuZwcx0vw=
            got:    sha256-hVa6Um0WkcsI8MwwkqwFwOqESTMzR2Ox9DSmESzEDfQ=
```

I don't know why, but recently pnpm deps have been non-reproducible for me. This also [happened with another project I maintain](https://github.com/NixOS/nixpkgs/pull/557495#discussion_r3886112698).
