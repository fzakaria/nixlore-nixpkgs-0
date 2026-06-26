From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] quickmem: 0.3.0 -> 1.0.0
Date: Fri, 26 Jun 2026 10:06:41 +0000
Message-ID: <535045.c4808553966@nixpkgs.nixlore.dev>
In-Reply-To: <535045@nixpkgs.nixlore.dev>
References: <535045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535045#issuecomment-4808553966
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With all the bumps everything affected builds.

I have not opened separate PRs because these bumps are tied together because of the major version change, i.e., quickmem updating first breaks arpa2-leaf and quick-sasl, either of those updating first would still break that package because it is now looking for a different major version of quickmem than available in Nixpkgs.

Let me know if it's better to split this up into multiple PRs or squash some commits or include adding ngi as maintainer.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535045`
Commit: `e4a5a548adcfb075b32e0978e19a5fc2287b9b6e`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- arpa2-leaf
- lillydap
- quick-sasl
- quickder
- quickmem
- tlspool
