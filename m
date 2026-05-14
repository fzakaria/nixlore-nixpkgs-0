From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.11] nginxStable, nginxMainline: patch multiple CVEs
Date: Thu, 14 May 2026 18:06:51 +0000
Message-ID: <520076.r4292288099@nixpkgs.nixlore.dev>
In-Reply-To: <520076@nixpkgs.nixlore.dev>
References: <520076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520076#pullrequestreview-4292288099
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Checked the patches, everything looks good.

Tests are passing, confirmed against some of my deployments.

Thanks for dealing with it <3

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 520076 --additional-package nginxMainline.tests --additional-package nginxStable.tests`
Commit: `f01a94c44b5fb216ddc2bd9de19806d25f76663d`

---
### `aarch64-linux`

  :white_check_mark: 33 packages built:

- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist
- nginx (nginxStable)
- nginx.doc (nginxStable.doc)
- nginxMainline
- nginxMainline.doc
- nginxStable.tests.acme-integration (nginxMainline.tests.acme-integration)
- nginxStable.tests.acme-integration-without-reload (nginxMainline.tests.acme-integration-without-reload)
- nginxStable.tests.nginx (nginxMainline.tests.nginx)
- nginxStable.tests.nginx-auth (nginxMainline.tests.nginx-auth)
- nginxStable.tests.nginx-etag (nginxMainline.tests.nginx-etag)
- nginxStable.tests.nginx-etag-compression (nginxMainline.tests.nginx-etag-compression)
- nginxStable.tests.nginx-globalredirect (nginxMainline.tests.nginx-globalredirect)
- nginxStable.tests.nginx-http3.angie (nginxMainline.tests.nginx-http3.angie)
- nginxStable.tests.nginx-http3.nginx (nginxMainline.tests.nginx-http3.nginx)
- nginxStable.tests.nginx-proxyprotocol (nginxMainline.tests.nginx-proxyprotocol)
- nginxStable.tests.nginx-pubhtml (nginxMainline.tests.nginx-pubhtml)
- nginxStable.tests.nginx-sso (nginxMainline.tests.nginx-sso)
- nginxStable.tests.nginx-status-page (nginxMainline.tests.nginx-status-page)
- nginxStable.tests.nginx-unix-socket (nginxMainline.tests.nginx-unix-socket)
- nginxStable.tests.variants.angie (nginxMainline.tests.variants.angie)
- nginxStable.tests.variants.nginxMainline (nginxMainline.tests.variants.nginxMainline)
- nginxStable.tests.variants.nginxShibboleth (nginxMainline.tests.variants.nginxShibboleth)
- nginxStable.tests.variants.nginxStable (nginxMainline.tests.variants.nginxStable)
- nginxStable.tests.variants.openresty (nginxMainline.tests.variants.openresty)
- nginxStable.tests.variants.tengine (nginxMainline.tests.variants.tengine)
- nginxShibboleth
- nginxShibboleth.doc
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist
- tests.testers.lycheeLinkCheck.network

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
