From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nccl-ep: init at 2.30.7-1
Date: Sun, 09 Aug 2026 09:08:02 +0000
Message-ID: <550538.c5230730205@nixpkgs.nixlore.dev>
In-Reply-To: <550538@nixpkgs.nixlore.dev>
References: <550538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550538#issuecomment-5230730205
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550538`
Commit: `51ddddecd17eeadb7632df53d2780e71a7aa1fdd`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- cudaPackages.nccl-ep
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- cudaPackages.nccl-ep
- tests.config-nix-unit

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.config-nix-unit

---

tests.config-nix-unit
<pre>error: filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted [&quot;/nix/var/nix/profiles/per-user/root/channels&quot;]</pre>
