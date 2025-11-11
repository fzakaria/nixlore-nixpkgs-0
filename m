From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ausweiskopie: fix on darwin
Date: Tue, 11 Nov 2025 03:46:46 +0000
Message-ID: <460250.c3514874898@nixpkgs.nixlore.dev>
In-Reply-To: <460250@nixpkgs.nixlore.dev>
References: <460250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460250#issuecomment-3514874898
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've checked on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/ausweiskopie.aarch64-darwin/all?page=2, the darwin builds never succeeded, the first darwin build produces the same error as the latest build.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 460250`
Commit: `ff94f2421fce3ef9d2a48c56591bb6f5d03ce04c`

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- ausweiskopie
- ausweiskopie.dist

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- ausweiskopie
- ausweiskopie.dist
