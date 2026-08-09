From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oboete: 0.2.5 -> 0.2.6
Date: Sun, 09 Aug 2026 15:09:59 +0000
Message-ID: <550804.c5232202479@nixpkgs.nixlore.dev>
In-Reply-To: <550804@nixpkgs.nixlore.dev>
References: <550804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550804#issuecomment-5232202479
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550804`
Commit: `bd8f7b0363baaf05c206d889d97a3f3cc945a3c3`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- oboete
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- oboete
- tests.config-nix-unit

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.config-nix-unit

---

tests.config-nix-unit
<pre>error: filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted [&quot;/nix/var/nix/profiles/per-user/root/channels&quot;]</pre>
