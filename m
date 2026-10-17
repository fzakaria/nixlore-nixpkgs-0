From: "notaclementine" <notaclementine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: add normaliseNixPaths override
Date: Sat, 17 Oct 2026 12:47:37 +0000
Message-ID: <575237.c6234061924@nixpkgs.nixlore.dev>
In-Reply-To: <575237@nixpkgs.nixlore.dev>
References: <575237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575237#issuecomment-6234061924
X-GitHub-Login: notaclementine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575237 --extra-nixpkgs-config '{ packageOverrides = pkgs: { btop = pkgs.btop.override { normaliseNixPaths = true; }; }; }' --package btop`
Commit: `f417e826505ef765c1763601fd36b2e954e2ea33`

---
### `x86_64-linux`

  ✅ 1 package built:

- btop

---
### `aarch64-linux`

  ✅ 1 package built:

- btop
