From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pawn-appetit: init at 0.11.0
Date: Sat, 24 Jan 2026 14:35:54 +0000
Message-ID: <483352.c3794754130@nixpkgs.nixlore.dev>
In-Reply-To: <483352@nixpkgs.nixlore.dev>
References: <483352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483352#issuecomment-3794754130
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin builds fail with a hash mismatch for the pnpm-deps. :disappointed: 

```
error: hash mismatch in fixed-output derivation '/nix/store/kas930x7gg77l8zw3m220ibbhcnzgxaq-pawn-appetit-pnpm-deps.drv':
         specified: sha256-brP1VYbuNvJcc0TGi7suADXwqxwNHbV6ZaJUhCUEg6w=
            got:    sha256-GMZd0FJOlT/uheqFAh0RgF6oeWDnyGLpucGYfvn6kf4=
```

Is this related to `pnpm_9` vs `pnpm_10` or somehow expected?
