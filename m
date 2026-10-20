From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] verible: fix build on aarch64-darwin
Date: Tue, 20 Oct 2026 14:32:32 +0000
Message-ID: <575419.c6293317331@nixpkgs.nixlore.dev>
In-Reply-To: <575419@nixpkgs.nixlore.dev>
References: <575419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575419#issuecomment-6293317331
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575419`
Commit: `de41595957522cd57adaed13cc5fae19fcc09435`

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- verible

---
Note: this was built on a machine with `sandbox = false` in `nix.conf`, equivalent to `--option sandbox false`. With the sandbox enabled, the build is expected to fail as it did in the earlier review until `__noChroot` is added in #576185.
