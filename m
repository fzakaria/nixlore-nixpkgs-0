From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.vectorchord: disable avx512vnni support
Date: Mon, 06 Jul 2026 18:26:26 +0000
Message-ID: <538998.r4638668953@nixpkgs.nixlore.dev>
In-Reply-To: <538998@nixpkgs.nixlore.dev>
References: <538998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538998#pullrequestreview-4638668953
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538998 --additional-package postgresql14Packages.vectorchord.tests --additional-package postgresql17Packages.vectorchord.tests --additional-package postgresql16Packages.vectorchord.tests --additional-package immich.tests --additional-package postgresql19Packages.vectorchord.tests --additional-package postgresql18Packages.vectorchord.tests --additional-package postgresql15Packages.vectorchord.tests`
Commit: `6b46cf6c6bcb106522c11ff59d317e616fa24230`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- postgresql19Packages.vectorchord.tests.extension

  :white_check_mark: 12 packages built:

- immich.tests.immich
- immich.tests.immich-vectorchord-reindex
- postgresql14Packages.vectorchord
- postgresql14Packages.vectorchord.tests.extension
- postgresql15Packages.vectorchord
- postgresql15Packages.vectorchord.tests.extension
- postgresql16Packages.vectorchord
- postgresql16Packages.vectorchord.tests.extension
- postgresql17Packages.vectorchord
- postgresql17Packages.vectorchord.tests.extension
- postgresqlPackages.vectorchord (postgresql18Packages.vectorchord)
- postgresql18Packages.vectorchord.tests.extension
