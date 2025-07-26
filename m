From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.84.3 -> 1.86.2
Date: Sat, 26 Jul 2025 03:40:59 +0000
Message-ID: <428442.c3121137976@nixpkgs.nixlore.dev>
In-Reply-To: <428442@nixpkgs.nixlore.dev>
References: <428442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428442#issuecomment-3121137976
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428442`
Commit: `ec0887200f1a55b7f8bd92db6ea8d6d2f4079fab`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- tailscale
- tailscale.derper
- trayscale

  :white_check_mark: 2 packages built:

- tailscale-gitops-pusher
- tailscale-nginx-auth

---

Error logs: `x86_64-linux`

tailscale
<pre>
        // Copyright (c) Tailscale Inc & AUTHORS
        // SPDX-License-Identifier: BSD-3-Clause
    license_test.go:111: file vendor/software.sslmate.com/src/go-pkcs12/pbkdf.go is missing Tailscale copyright header:

        // Copyright (c) Tailscale Inc & AUTHORS
        // SPDX-License-Identifier: BSD-3-Clause
    license_test.go:111: file vendor/software.sslmate.com/src/go-pkcs12/pkcs12.go is missing Tailscale copyright header:

        // Copyright (c) Tailscale Inc & AUTHORS
        // SPDX-License-Identifier: BSD-3-Clause
    license_test.go:111: file vendor/software.sslmate.com/src/go-pkcs12/safebags.go is missing Tailscale copyright header:

        // Copyright (c) Tailscale Inc & AUTHORS
        // SPDX-License-Identifier: BSD-3-Clause
--- FAIL: TestGoVersion (0.00s)
    version_test.go:42: Failed to get ./tool/go version: fork/exec ./tool/go: no such file or directory
FAIL
FAIL	tailscale.com	0.183s
FAIL</pre>
