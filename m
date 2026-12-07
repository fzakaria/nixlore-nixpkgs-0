From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/docker: enable strictDeps, enable structuredAttrs
Date: Mon, 07 Dec 2026 14:55:29 +0000
Message-ID: <598776.c7485940158@nixpkgs.nixlore.dev>
In-Reply-To: <598776@nixpkgs.nixlore.dev>
References: <598776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598776#issuecomment-7485940158
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598776 --package nixosTests.docker --package nixosTests.docker-tools --package nixosTests.docker-tools-cross --package nixosTests.docker-registry --package nixosTests.docker-tools-nix-shell --package nixosTests.docker-tools-overlay --package nixosTests.docker-autoprune --package nixosTests.docker-rootless`
Commit: `275d98bcc5d2b33f346df6a59263d4af34035893`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- nixosTests.docker-tools-cross

  ✅ 6 tests built:

- nixosTests.docker-rootless
- nixosTests.docker
- nixosTests.docker-tools-overlay
- nixosTests.docker-autoprune
- nixosTests.docker-registry
- nixosTests.docker-tools
