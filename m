From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valhalla: 3.8.3 -> 3.9.0
Date: Sun, 04 Oct 2026 14:59:29 +0000
Message-ID: <514699.r5406776082@nixpkgs.nixlore.dev>
In-Reply-To: <514699@nixpkgs.nixlore.dev>
References: <514699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514699#pullrequestreview-5406776082
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good and the build failure does not seem to be caused by this change https://hydra.nixos.org/build/347176984/step/2/log

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514699 --tests`
Commit: `771c52cb0262224f779484dd3b41d22cdeb54eb9`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- osmscout-server

  ✅ 1 test built:

- valhalla.tests.pkg-config

  ✅ 1 package built:

- valhalla

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
