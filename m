From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] nginx: 1.28.2 -> 1.28.3, nginxMainline: 1.29.5 -> 1.29.7
Date: Sat, 28 Mar 2026 21:28:40 +0000
Message-ID: <504168.r4026048681@nixpkgs.nixlore.dev>
In-Reply-To: <504168@nixpkgs.nixlore.dev>
References: <504168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504168#pullrequestreview-4026048681
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, tests succeed.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 504168 --additional-package nginxMainline.tests --additional-package nginx.tests`
Commit: `0a2c623cf11b4d9a0e071b7e0f63cca1d0b6ecba`

---
### `x86_64-linux`

  :white_check_mark: 33 packages built:

- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist
- nginx (nginxStable)
- nginx.doc (nginxStable.doc)
- nginx.tests.acme-integration (nginxMainline.tests.acme-integration)
- nginx.tests.acme-integration-without-reload (nginxMainline.tests.acme-integration-without-reload)
- nginx.tests.nginx (nginxMainline.tests.nginx)
- nginx.tests.nginx-auth (nginxMainline.tests.nginx-auth)
- nginx.tests.nginx-etag (nginxMainline.tests.nginx-etag)
- nginx.tests.nginx-etag-compression (nginxMainline.tests.nginx-etag-compression)
- nginx.tests.nginx-globalredirect (nginxMainline.tests.nginx-globalredirect)
- nginx.tests.nginx-http3.angie (nginxMainline.tests.nginx-http3.angie)
- nginx.tests.nginx-http3.nginx (nginxMainline.tests.nginx-http3.nginx)
- nginx.tests.nginx-proxyprotocol (nginxMainline.tests.nginx-proxyprotocol)
- nginx.tests.nginx-pubhtml (nginxMainline.tests.nginx-pubhtml)
- nginx.tests.nginx-sso (nginxMainline.tests.nginx-sso)
- nginx.tests.nginx-status-page (nginxMainline.tests.nginx-status-page)
- nginx.tests.nginx-unix-socket (nginxMainline.tests.nginx-unix-socket)
- nginx.tests.variants.angie (nginxMainline.tests.variants.angie)
- nginx.tests.variants.nginxMainline (nginxMainline.tests.variants.nginxMainline)
- nginx.tests.variants.nginxShibboleth (nginxMainline.tests.variants.nginxShibboleth)
- nginx.tests.variants.nginxStable (nginxMainline.tests.variants.nginxStable)
- nginx.tests.variants.openresty (nginxMainline.tests.variants.openresty)
- nginx.tests.variants.tengine (nginxMainline.tests.variants.tengine)
- nginxMainline
- nginxMainline.doc
- nginxShibboleth
- nginxShibboleth.doc
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist
- tests.testers.lycheeLinkCheck.network

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
