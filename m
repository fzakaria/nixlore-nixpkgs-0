From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: signal nginx through systemd after log rotation
Date: Thu, 26 Nov 2026 16:27:44 +0000
Message-ID: <592147.r6077550219@nixpkgs.nixlore.dev>
In-Reply-To: <592147@nixpkgs.nixlore.dev>
References: <592147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592147#pullrequestreview-6077550219
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change looks good, let's merge.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592147 --additional-package nginx.tests`
Commit: `2f26329e01f9af326eaf8e117766931f05f84531`

---
### `aarch64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ✅ 22 tests built:

- nginx.tests.acme-integration
- nginx.tests.acme-integration-without-reload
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
- nginx.tests.tmpdir
- nginx.tests.status-page
- nginx.tests.unix-socket

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
