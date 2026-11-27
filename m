From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] nixos/nginx: signal nginx through systemd after log rotation
Date: Fri, 27 Nov 2026 14:06:33 +0000
Message-ID: <593708.r6089346026@nixpkgs.nixlore.dev>
In-Reply-To: <593708@nixpkgs.nixlore.dev>
References: <593708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593708#pullrequestreview-6089346026
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593708 --additional-package nginx.tests`
Commit: `69f2d0d0a00fb852268d09dcb649448509a2ee05`

---
### `aarch64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ✅ 20 tests built:

- nginx.tests.auth
- nginx.tests.basic
- nginx.tests.dynamic-modules
- nginx.tests.etag
- nginx.tests.etag-compression
- nginx.tests.globalredirect
- nginx.tests.grpc-error-pages
- nginx.tests.http3
- nginx.tests.lua
- nginx.tests.mime
- nginx.tests.modsecurity
- nginx.tests.moreheaders
- nginx.tests.njs
- nginx.tests.otel
- nginx.tests.proxyprotocol
- nginx.tests.pubhtml
- nginx.tests.sso
- nginx.tests.status-page
- nginx.tests.tmpdir
- nginx.tests.unix-socket
