From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bentopdf: init at 1.15.4
Date: Wed, 11 Feb 2026 11:47:07 +0000
Message-ID: <477863.c3883929144@nixpkgs.nixlore.dev>
In-Reply-To: <477863@nixpkgs.nixlore.dev>
References: <477863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477863#issuecomment-3883929144
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477863`
Commit: `be0dc0ee04368f8573001cfc19bc59d3e72ae31a`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- bentopdf
```nix
bentopdf-1.15.4-npm-deps> building '/nix/store/9nyzk8gb5x0z34c8v02adin76xihq0gj-bentopdf-1.15.4-npm-deps.drv'
bentopdf-1.15.4-npm-deps> Running phase: unpackPhase
bentopdf-1.15.4-npm-deps> unpacking source archive /nix/store/7s0paxzj3dsikj2acpx78qivp350v83w-source
bentopdf-1.15.4-npm-deps> source root is source
bentopdf-1.15.4-npm-deps> Running phase: patchPhase
bentopdf-1.15.4-npm-deps> /nix/store/lajqvvaxn87hc409wkxlzfq89ycf0pw4-stdenv-linux/setup: line 260: jq: command not found
bentopdf-1.15.4-npm-deps> /nix/store/lajqvvaxn87hc409wkxlzfq89ycf0pw4-stdenv-linux/setup: line 263: jq: command not found
error: Cannot build '/nix/store/9nyzk8gb5x0z34c8v02adin76xihq0gj-bentopdf-1.15.4-npm-deps.drv'.
       Reason: builder failed with exit code 127.
       Output paths:
         /nix/store/4wk016zdiccxw6nxwnm2bq5dwymlqh3n-bentopdf-1.15.4-npm-deps
       Last 6 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/7s0paxzj3dsikj2acpx78qivp350v83w-source
       > source root is source
       > Running phase: patchPhase
       > /nix/store/lajqvvaxn87hc409wkxlzfq89ycf0pw4-stdenv-linux/setup: line 260: jq: command not found
       > /nix/store/lajqvvaxn87hc409wkxlzfq89ycf0pw4-stdenv-linux/setup: line 263: jq: command not found
       For full logs, run:
         nix log /nix/store/9nyzk8gb5x0z34c8v02adin76xihq0gj-bentopdf-1.15.4-npm-deps.drv
error: Cannot build '/nix/store/b65g036c51h9iysmzncxfkgjdcnrbjnw-bentopdf-1.15.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/h12g833ifqf30v5nm0fiv1jsj9s27cx4-bentopdf-1.15.4
error: Cannot build '/nix/store/7hw9m5hvc2iss2w5sp72c19ajcrajqdx-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bqrzahc3087ggcp3k6jyb3zw36fcfsy8-review-shell
```
