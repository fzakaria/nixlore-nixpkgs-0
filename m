From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-eval-jobs: 2.34.3 -> 2.35.0
Date: Thu, 06 Aug 2026 05:07:53 +0000
Message-ID: <549499.c5200615449@nixpkgs.nixlore.dev>
In-Reply-To: <549499@nixpkgs.nixlore.dev>
References: <549499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549499#issuecomment-5200615449
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a different issue with this, where my evals always end like this:

```
error: while sending exit, evaluation worker exited with exit code 1, (possible infinite recursion)
```

There's no infinite recursion, as running with nix-eval-jobs from a Nixpkgs before this landed but on the same code evaluates fine. https://github.com/NixOS/nix-eval-jobs/pull/424 would be my best guess for the cause, but I'm not that familiar with nix-eval-jobs code so I could be wrong.
