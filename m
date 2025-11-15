From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] korrect: 0.2.1 -> 0.3.3
Date: Sat, 15 Nov 2025 10:59:18 +0000
Message-ID: <460269.c3536340130@nixpkgs.nixlore.dev>
In-Reply-To: <460269@nixpkgs.nixlore.dev>
References: <460269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460269#issuecomment-3536340130
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 460269`
Commit: `7c91e78bd671565d3342499f6cf2807fe956059d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- korrect

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- korrect

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- korrect

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- korrect

Not sure what's going on with the `x86_64-linux` build, manually building that with `nix-build --attr korrect --eval-system x86_64-linux` works fine.
