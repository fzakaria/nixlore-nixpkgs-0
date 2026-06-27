From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] curl{,Minimal}: patch shebang of wcurl script with host runtimeShell
Date: Sat, 27 Jun 2026 04:04:55 +0000
Message-ID: <535878.c4815147022@nixpkgs.nixlore.dev>
In-Reply-To: <535878@nixpkgs.nixlore.dev>
References: <535878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535878#issuecomment-4815147022
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.

```
error: Build failed due to failed dependency
error: Cannot build '/nix/store/mk0xq9k7p9ln0yzjf8yynh7fgakpw5av-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5nmawz1sc81drv5ljakh42z8rlaz37ji-review-shell
error: output '/nix/store/h2rys40v6ny60g1j75s2vmy89ys5hyvi-curl-aarch64-unknown-linux-gnu-8.20.0-dev' is not allowed to refer to the following paths:
         /nix/store/fmmhdx9k95s8iqag7zip533mbl3f27sw-bash-5.3p9
```
