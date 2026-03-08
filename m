From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.requests-ratelimiter: unbreak
Date: Sun, 08 Mar 2026 21:32:59 +0000
Message-ID: <497999.c4020060338@nixpkgs.nixlore.dev>
In-Reply-To: <497999@nixpkgs.nixlore.dev>
References: <497999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497999#issuecomment-4020060338
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497999`
Commit: `308e6fd1a32b83be1fda65198e986e9488093568`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- zerobin
- zerobin.dist

  :x: 2 packages failed to build:

- sbomnix
- sbomnix.dist

  :white_check_mark: 6 packages built:

- conkeyscan
- conkeyscan.dist
- python313Packages.clize
- python313Packages.clize.dist
- python314Packages.clize
- python314Packages.clize.dist
```bash
[...]
       > Successfully built requests_ratelimiter-0.9.2-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for requests_ratelimiter-0.9.2-py3-none-any.whl
       >   - pyrate-limiter~=4.0 not satisfied by version 2.10.0
       For full logs, run:
         nix-store -l /nix/store/4yw2z8xjnjv51nsm9gn6rfcyr8ri582s-python3.13-requests-ratelimiter-0.9.2.drv
```
