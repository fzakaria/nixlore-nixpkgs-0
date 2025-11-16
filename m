From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.19.5
Date: Sun, 16 Nov 2025 00:00:15 +0000
Message-ID: <460095.c3537127289@nixpkgs.nixlore.dev>
In-Reply-To: <460095@nixpkgs.nixlore.dev>
References: <460095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460095#issuecomment-3537127289
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 460095`
Commit: `b736592099190e6960ac7b887cd697a961fd74b1`

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- postgresql14Packages.pg_search
- postgresql15Packages.pg_search
- postgresql16Packages.pg_search
- postgresqlPackages.pg_search (postgresql17Packages.pg_search)

  :white_check_mark: 1 package built:

- cargo-pgrx_0_15_0

---

Error logs: `aarch64-linux`

postgresql15Packages.pg_search
<pre>/init: /execenv: line 55: cargo-pgrx=/nix/store/l50wv5npa4cs520sc8rwnxz7p8dg5qm1-cargo-pgrx-0.15.0: not found</pre>
