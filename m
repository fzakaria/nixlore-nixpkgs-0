From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.25.2 -> 1.26.0
Date: Sat, 08 Aug 2026 12:42:35 +0000
Message-ID: <550102.c5226150755@nixpkgs.nixlore.dev>
In-Reply-To: <550102@nixpkgs.nixlore.dev>
References: <550102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550102#issuecomment-5226150755
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550102 --package unbound.tests --package unbound --package unbound-full`
Commit: `35bf5426bff1a58d31ca08dcb4b0876ec727c01e`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- unbound.tests.nixos-test
- unbound.tests.nixos-test-exporter

  :white_check_mark: 3 packages built:

- unbound
- unbound-full
- unbound.tests.gnutls

Test failures are due to unrelated python module failures
