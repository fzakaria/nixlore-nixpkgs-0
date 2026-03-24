From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: 0.1.42 -> 0.1.58
Date: Tue, 24 Mar 2026 02:17:54 +0000
Message-ID: <502565.r3995832363@nixpkgs.nixlore.dev>
In-Reply-To: <502565@nixpkgs.nixlore.dev>
References: <502565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502565#pullrequestreview-3995832363
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, thanks for addressing the reviews.
For this package, Hydra on Darwin was more unstable than GHA before. If that happens again, we can reconsider skipping the tests with `doCheck = !stdenv.hostPlatform.isDarwin;`.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 502565`
Commit: `3f461ca802a9b5944878fb30c8c30562c800f5f7`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rumdl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rumdl

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- rumdl

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- rumdl

Reviewed-by: kachick <kachick@users.noreply.github.com>
