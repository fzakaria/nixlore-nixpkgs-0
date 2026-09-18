From: "encode42" <encode42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mrpack-install: fix build on darwin, modernize
Date: Fri, 18 Sep 2026 01:53:53 +0000
Message-ID: <563889.r5243410761@nixpkgs.nixlore.dev>
In-Reply-To: <563889@nixpkgs.nixlore.dev>
References: <563889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563889#pullrequestreview-5243410761
X-GitHub-Login: encode42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Not thrilled with the semantics change (`let ... in` -> `finalAttrs`), but I'd rather the package build on darwin than nitpick. Version correctly reported now.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563889`
Commit: `2db16f07dbc0feb08f0050ace9b79213f9ed7e7a`

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- mrpack-install

Reviewed-by: encode42 <encode42@users.noreply.github.com>
