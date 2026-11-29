From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] nixos/nginx: signal nginx through systemd after log rotation
Date: Sun, 29 Nov 2026 14:46:45 +0000
Message-ID: <595052.r6103368540@nixpkgs.nixlore.dev>
In-Reply-To: <595052@nixpkgs.nixlore.dev>
References: <595052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595052#pullrequestreview-6103368540
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 595052 --additional-package nginx.tests`
Commit: `d1b0f88aaa61180273d3a27f11fc7c8f5073a5aa`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- nginx.tests.variants.tengine

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ✅ 19 tests built:

- nginx.tests.nginx-auth
- nginx.tests.nginx-etag
- nginx.tests.nginx
- nginx.tests.acme-integration
- nginx.tests.acme-integration-without-reload
- nginx.tests.nginx-etag-compression
- nginx.tests.nginx-globalredirect
- nginx.tests.nginx-http3.angie
- nginx.tests.nginx-http3.nginx
- nginx.tests.nginx-proxyprotocol
- nginx.tests.nginx-pubhtml
- nginx.tests.nginx-sso
- nginx.tests.nginx-unix-socket
- nginx.tests.nginx-status-page
- nginx.tests.variants.nginxMainline
- nginx.tests.variants.angie
- nginx.tests.variants.nginxStable
- nginx.tests.variants.nginxShibboleth
- nginx.tests.variants.openresty
