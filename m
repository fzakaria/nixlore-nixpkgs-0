From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: 1.30.2 -> 1.30.3; nginxMainline: 1.31.1 -> 1.31.2
Date: Thu, 18 Jun 2026 21:40:15 +0000
Message-ID: <533009.c4746345289@nixpkgs.nixlore.dev>
In-Reply-To: <533009@nixpkgs.nixlore.dev>
References: <533009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533009#issuecomment-4746345289
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not repro the build failures and all tests succeed.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533009 --additional-package nginxMainline.tests --additional-package nginx.tests`
Commit: `ff3edfc4dbafa1a1d92d8be2292c7f3b2dfa6451`

---
### `x86_64-linux`

  :white_check_mark: 32 packages built:

- devpi-client
- devpi-server
- nginx (nginxStable)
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
- nginxShibboleth
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python313Packages.devpi-web
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- python314Packages.devpi-web
- tests.testers.lycheeLinkCheck.network
