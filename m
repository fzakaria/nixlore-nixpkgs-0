From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: 0.10.1.1 -> 0.10.2
Date: Thu, 02 Oct 2025 22:14:28 +0000
Message-ID: <447722.c3363395632@nixpkgs.nixlore.dev>
In-Reply-To: <447722@nixpkgs.nixlore.dev>
References: <447722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447722#issuecomment-3363395632
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447722`
Commit: `e7fb8960241ab2211c471004bcd2b04683767c33`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)

  :white_check_mark: 6 packages built:

- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.vllm
- python313Packages.vllm.dist

---

Error logs: `x86_64-linux`

vllm
<pre>[nixbuild.net] Cached build failure. The id of the previously failed build is 4565380. See this link for the failed build details and logs: https://nixbuild.net/builds/4565380?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxD5BSINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYg9eyp0wYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEITTlgISJAgAEiAGRu1AM51kzPYGl4nShP2nj4SwLZdIQEZhBaIO6KS15xpATQzlvJ7Y-SLutaWbRFkbSrm3qOrarrHr60v_1kS5vx08FGnOtkZSZjwNvMDFTJwiO1O-MfmWac0BNAXtrNz8ASIiCiAuWrCOa6uQpEanWP7s1LJ8iKWZhtugtJoeboULO7JD1w==
[nixbuild.net] To turn off build failure caching, see https://docs.nixbuild.net/settings/#reuse-build-failures</pre>
