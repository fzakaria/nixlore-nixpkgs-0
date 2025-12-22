From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] crabfit-api: regenerate lockfile, mark vulnerable
Date: Mon, 22 Dec 2025 18:56:06 +0000
Message-ID: <473363.c3683647065@nixpkgs.nixlore.dev>
In-Reply-To: <473363@nixpkgs.nixlore.dev>
References: <473363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473363#issuecomment-3683647065
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 473363 --extra-nixpkgs-config '{ permittedInsecurePackages = [ "crabfit-api-0-unstable-2023-08-02" ]; }' --additional-package nixosTests.crabfit`
Commit: `ac9695810f2f4bb402f3d7dc7dc5087c3bc915f8`

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.crabfit

  :white_check_mark: 1 package built:

- crabfit-api

---
### `aarch64-linux`

  :white_check_mark: 1 test built:

- nixosTests.crabfit

  :white_check_mark: 1 package built:

- crabfit-api
