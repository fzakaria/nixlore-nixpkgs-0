From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.citus: 14.2.0 -> 14.4.1
Date: Mon, 07 Dec 2026 18:21:05 +0000
Message-ID: <598857.c7491816410@nixpkgs.nixlore.dev>
In-Reply-To: <598857@nixpkgs.nixlore.dev>
References: <598857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598857#issuecomment-7491816410
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598857 --tests`
Commit: `a5d2a65e9829910958ba8b117a4d866471bd5fe0`

---
### `x86_64-linux`

  ✅ 4 tests built:

- postgresql15Packages.citus.tests.extension
- postgresql16Packages.citus.tests.extension
- postgresqlPackages.citus.tests.extension (postgresql18Packages.citus.tests.extension)
- postgresql17Packages.citus.tests.extension

  ✅ 4 packages built:

- postgresqlPackages.citus (postgresql18Packages.citus)
- postgresql16Packages.citus
- postgresql15Packages.citus
- postgresql17Packages.citus

---
### `aarch64-linux`

  ✅ 4 tests built:

- postgresqlPackages.citus.tests.extension (postgresql18Packages.citus.tests.extension)
- postgresql17Packages.citus.tests.extension
- postgresql16Packages.citus.tests.extension
- postgresql15Packages.citus.tests.extension

  ✅ 4 packages built:

- postgresql15Packages.citus
- postgresql17Packages.citus
- postgresqlPackages.citus (postgresql18Packages.citus)
- postgresql16Packages.citus

---
### `aarch64-darwin`

  ⏩ 5 packages marked as broken and skipped:

- postgresql16Packages.citus.tests.extension
- postgresql15Packages.citus.tests.extension
- postgresql17Packages.citus.tests.extension
- postgresql18Packages.citus.tests.extension
- postgresqlPackages.citus.tests.extension

  ✅ 4 packages built:

- postgresql15Packages.citus
- postgresqlPackages.citus (postgresql18Packages.citus)
- postgresql17Packages.citus
- postgresql16Packages.citus
