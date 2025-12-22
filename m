From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] crabfit-api: regenerate lockfile, mark vulnerable
Date: Mon, 22 Dec 2025 18:39:33 +0000
Message-ID: <473364.c3683539886@nixpkgs.nixlore.dev>
In-Reply-To: <473364@nixpkgs.nixlore.dev>
References: <473364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473364#issuecomment-3683539886
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 473364 --extra-nixpkgs-config '{ permittedInsecurePackages = [ "crabfit-api-0-unstable-2023-08-02" ]; }' --additional-package nixosTests.crabfit`
Commit: `73878a25196ad9b1bd699a7331795b3cf31c2ab4`

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.crabfit

  :white_check_mark: 2 packages built:

- crabfit-api
- nixpkgs-manual

---
### `aarch64-linux`

  :white_check_mark: 1 test built:

- nixosTests.crabfit

  :white_check_mark: 2 packages built:

- crabfit-api
- nixpkgs-manual
