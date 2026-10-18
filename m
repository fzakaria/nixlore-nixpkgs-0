From: "notaclementine" <notaclementine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: add normaliseNixPaths override
Date: Sun, 18 Oct 2026 01:26:20 +0000
Message-ID: <575458.c6244205545@nixpkgs.nixlore.dev>
In-Reply-To: <575458@nixpkgs.nixlore.dev>
References: <575458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575458#issuecomment-6244205545
X-GitHub-Login: notaclementine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575458 --extra-nixpkgs-config '{ packageOverrides = pkgs: { btop = pkgs.btop.override { normaliseNixPaths = true; }; }; }' --package btop`
Commit: `e9c1bdef2306939d454d308980527ae5ef68937a`

---
### `x86_64-linux`

  ✅ 1 package built:

- btop
