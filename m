From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.graph-tool: 3.6 -> 3.7
Date: Thu, 17 Sep 2026 21:10:57 +0000
Message-ID: <557952.c5721276009@nixpkgs.nixlore.dev>
In-Reply-To: <557952@nixpkgs.nixlore.dev>
References: <557952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557952#issuecomment-5721276009
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i'm unable to build this on 64gb ram

Thanks for giving it a try, unfortunately the package is very resource-intensive to build.

Running it like this works for me on a 64GB RAM machine: `nixpkgs-review pr --option max-jobs 1 --option cores 4 557952`.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 557952`
Commit: `1fa37338f2e52dca29e7862ad6a5790c018973b5`

---
### `x86_64-linux`

  ✅ 2 packages built:

- python314Packages.graph-tool
- python313Packages.graph-tool
