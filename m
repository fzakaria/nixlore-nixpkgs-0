From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [26.05] nginxStable: 1.30.7 -> 1.30.8, nginxMainline: 1.31.9 -> 1.31.10
Date: Mon, 23 Nov 2026 21:02:04 +0000
Message-ID: <592172.c7113904535@nixpkgs.nixlore.dev>
In-Reply-To: <592172@nixpkgs.nixlore.dev>
References: <592172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592172#issuecomment-7113904535
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592172 --tests`
Commit: `0fdb37c0f52a5e5be5073d9bd9ef53ca7d7e1c0e`

---
### `x86_64-linux`

  ⏩ 4 packages marked as broken and skipped:

- nginx.tests.variants.tengine
- nginxMainline.tests.variants.tengine
- nginxShibboleth.tests.variants.tengine
- nginxStable.tests.variants.tengine

  ✅ 22 tests built:

- devpi-server.tests.version (python313Packages.devpi-server.tests.version)
- devpi-server.tests.devpi-server (python313Packages.devpi-server.tests.devpi-server, python314Packages.devpi-server.tests.devpi-server)
- nginx.tests.acme-integration-without-reload (nginxMainline.tests.acme-integration-without-reload, nginxShibboleth.tests.acme-integration-without-reload, nginxStable.tests.acme-integration-without-reload)
- nginx.tests.acme-integration (nginxMainline.tests.acme-integration, nginxShibboleth.tests.acme-integration, nginxStable.tests.acme-integration)
- nginx.tests.nginx (nginxMainline.tests.nginx, nginxShibboleth.tests.nginx, nginxStable.tests.nginx)
- nginx.tests.nginx-auth (nginxMainline.tests.nginx-auth, nginxShibboleth.tests.nginx-auth, nginxStable.tests.nginx-auth)
- nginx.tests.nginx-etag (nginxMainline.tests.nginx-etag, nginxShibboleth.tests.nginx-etag, nginxStable.tests.nginx-etag)
- nginx.tests.nginx-etag-compression (nginxMainline.tests.nginx-etag-compression, nginxShibboleth.tests.nginx-etag-compression, nginxStable.tests.nginx-etag-compression)
- nginx.tests.nginx-globalredirect (nginxMainline.tests.nginx-globalredirect, nginxShibboleth.tests.nginx-globalredirect, nginxStable.tests.nginx-globalredirect)
- nginx.tests.nginx-http3.angie (nginxMainline.tests.nginx-http3.angie, nginxShibboleth.tests.nginx-http3.angie, nginxStable.tests.nginx-http3.angie)
- nginx.tests.nginx-http3.nginx (nginxMainline.tests.nginx-http3.nginx, nginxShibboleth.tests.nginx-http3.nginx, nginxStable.tests.nginx-http3.nginx)
- nginx.tests.nginx-proxyprotocol (nginxMainline.tests.nginx-proxyprotocol, nginxShibboleth.tests.nginx-proxyprotocol, nginxStable.tests.nginx-proxyprotocol)
- nginx.tests.nginx-pubhtml (nginxMainline.tests.nginx-pubhtml, nginxShibboleth.tests.nginx-pubhtml, nginxStable.tests.nginx-pubhtml)
- nginx.tests.nginx-sso (nginxMainline.tests.nginx-sso, nginxShibboleth.tests.nginx-sso, nginxStable.tests.nginx-sso)
- nginx.tests.nginx-status-page (nginxMainline.tests.nginx-status-page, nginxShibboleth.tests.nginx-status-page, nginxStable.tests.nginx-status-page)
- nginx.tests.nginx-unix-socket (nginxMainline.tests.nginx-unix-socket, nginxShibboleth.tests.nginx-unix-socket, nginxStable.tests.nginx-unix-socket)
- nginx.tests.variants.angie (nginxMainline.tests.variants.angie, nginxShibboleth.tests.variants.angie, nginxStable.tests.variants.angie)
- nginx.tests.variants.nginxMainline (nginxMainline.tests.variants.nginxMainline, nginxShibboleth.tests.variants.nginxMainline, nginxStable.tests.variants.nginxMainline)
- nginx.tests.variants.nginxShibboleth (nginxMainline.tests.variants.nginxShibboleth, nginxShibboleth.tests.variants.nginxShibboleth, nginxStable.tests.variants.nginxShibboleth)
- nginx.tests.variants.nginxStable (nginxMainline.tests.variants.nginxStable, nginxShibboleth.tests.variants.nginxStable, nginxStable.tests.variants.nginxStable)
- nginx.tests.variants.openresty (nginxMainline.tests.variants.openresty, nginxShibboleth.tests.variants.openresty, nginxStable.tests.variants.openresty)
- python314Packages.devpi-server.tests.version

  ✅ 12 packages built:

- devpi-server
- nginx (nginxStable)
- devpi-client
- nginxMainline
- nginxShibboleth
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python313Packages.devpi-web
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- python314Packages.devpi-web
- tests.testers.lycheeLinkCheck.network
