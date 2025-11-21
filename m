From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-mockery: 3.5.5 -> 3.6.1
Date: Fri, 21 Nov 2025 08:44:23 +0000
Message-ID: <461036.c3562002291@nixpkgs.nixlore.dev>
In-Reply-To: <461036@nixpkgs.nixlore.dev>
References: <461036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461036#issuecomment-3562002291
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I'm getting when building `opencloud` with this update:
```shell
protogen:
---------------------------
make[1]: Entering directory '/private/tmp/nix-build-opencloud-3.7.0.drv-0/source/protogen'
- generate-prod: no action required

mockery
2025-11-21T08:43:49.217697000Z INF Starting mockery config-file=/private/tmp/nix-build-opencloud-3.7.0.drv-0/source/protogen/.mockery.yaml version=v3.6.1
2025-11-21T08:43:49.217739000Z INF Parsing configured packages... version=v3.6.1
2025-11-21T08:43:49.461797000Z INF Done parsing configured packages. version=v3.6.1
2025-11-21T08:43:49.461835000Z ERR interface not found in source. View the linked documentation for possible reasons why this might occur. docs-url=https://vektra.github.io/mockery/v3.6/faq/#error-interface-not-found-in-source interface=ThumbnailService package-path=github.com/opencloud-eu/opencloud/protogen/gen/opencloud/services/thumbnails/v0 version=v3.6.1
2025-11-21T08:43:49.461847000Z ERR interface not found in source. View the linked documentation for possible reasons why this might occur. docs-url=https://vektra.github.io/mockery/v3.6/faq/#error-interface-not-found-in-source interface=EventHistoryService package-path=github.com/opencloud-eu/opencloud/protogen/gen/opencloud/services/eventhistory/v0 version=v3.6.1
2025-11-21T08:43:49.461856000Z ERR interface not found in source. View the linked documentation for possible reasons why this might occur. docs-url=https://vektra.github.io/mockery/v3.6/faq/#error-interface-not-found-in-source interface=PoliciesProviderService package-path=github.com/opencloud-eu/opencloud/protogen/gen/opencloud/services/policies/v0 version=v3.6.1
2025-11-21T08:43:49.461865000Z ERR interface not found in source. View the linked documentation for possible reasons why this might occur. docs-url=https://vektra.github.io/mockery/v3.6/faq/#error-interface-not-found-in-source interface=SearchProviderService package-path=github.com/opencloud-eu/opencloud/protogen/gen/opencloud/services/search/v0 version=v3.6.1
2025-11-21T08:43:49.461872000Z ERR interface not found in source. View the linked documentation for possible reasons why this might occur. docs-url=https://vektra.github.io/mockery/v3.6/faq/#error-interface-not-found-in-source interface=ValueService package-path=github.com/opencloud-eu/opencloud/protogen/gen/opencloud/services/settings/v0 version=v3.6.1
make[1]: *** [Makefile:11: go-generate] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-opencloud-3.7.0.drv-0/source/protogen'
make: *** [Makefile:148: generate-prod] Error 1
error: builder for '/nix/store/6psilgv3qgpxpn81620m6v3fir3vf84r-opencloud-3.7.0.drv' failed with exit code 2;
       last 25 log lines:
       > 2025-11-21T08:43:48.897187000Z INF Starting mockery config-file=/private/tmp/nix-build-opencloud-3.7.0.drv-0/source/pkg/.mockery.yaml version=v3.6.1
       > 2025-11-21T08:43:48.897224000Z INF Parsing configured packages... version=v3.6.1
       > 2025-11-21T08:43:49.144127000Z INF Done parsing configured packages. version=v3.6.1
       > 2025-11-21T08:43:49.144294000Z INF adding interface to collection collection=/private/tmp/nix-build-opencloud-3.7.0.drv-0/source/pkg/oidc/mocks/oidc_client.go interface=OIDCClient package-path=github.com/opencloud-eu/opencloud/pkg/oidc version=v3.6.1
       > 2025-11-21T08:43:49.144476000Z INF Executing template file=/private/tmp/nix-build-opencloud-3.7.0.drv-0/source/pkg/oidc/mocks/oidc_client.go version=v3.6.1
       > 2025-11-21T08:43:49.146148000Z INF Writing template to file file=/private/tmp/nix-build-opencloud-3.7.0.drv-0/source/pkg/oidc/mocks/oidc_client.go version=v3.6.1
       > make[1]: Leaving directory '/private/tmp/nix-build-opencloud-3.7.0.drv-0/source/pkg'
       >
       > protogen:
       > ---------------------------
       > make[1]: Entering directory '/private/tmp/nix-build-opencloud-3.7.0.drv-0/source/protogen'
       > - generate-prod: no action required
       >
       > mockery
       > 2025-11-21T08:43:49.217697000Z INF Starting mockery config-file=/private/tmp/nix-build-opencloud-3.7.0.drv-0/source/protogen/.mockery.yaml version=v3.6.1
       > 2025-11-21T08:43:49.217739000Z INF Parsing configured packages... version=v3.6.1
       > 2025-11-21T08:43:49.461797000Z INF Done parsing configured packages. version=v3.6.1
       > 2025-11-21T08:43:49.461835000Z ERR interface not found in source. View the linked documentation for possible reasons why this might occur. docs-url=https://vektra.github.io/mockery/v3.6/faq/#error-interface-not-found-in-source interface=ThumbnailService package-path=github.com/opencloud-eu/opencloud/protogen/gen/opencloud/services/thumbnails/v0 version=v3.6.1
       > 2025-11-21T08:43:49.461847000Z ERR interface not found in source. View the linked documentation for possible reasons why this might occur. docs-url=https://vektra.github.io/mockery/v3.6/faq/#error-interface-not-found-in-source interface=EventHistoryService package-path=github.com/opencloud-eu/opencloud/protogen/gen/opencloud/services/eventhistory/v0 version=v3.6.1
       > 2025-11-21T08:43:49.461856000Z ERR interface not found in source. View the linked documentation for possible reasons why this might occur. docs-url=https://vektra.github.io/mockery/v3.6/faq/#error-interface-not-found-in-source interface=PoliciesProviderService package-path=github.com/opencloud-eu/opencloud/protogen/gen/opencloud/services/policies/v0 version=v3.6.1
       > 2025-11-21T08:43:49.461865000Z ERR interface not found in source. View the linked documentation for possible reasons why this might occur. docs-url=https://vektra.github.io/mockery/v3.6/faq/#error-interface-not-found-in-source interface=SearchProviderService package-path=github.com/opencloud-eu/opencloud/protogen/gen/opencloud/services/search/v0 version=v3.6.1
       > 2025-11-21T08:43:49.461872000Z ERR interface not found in source. View the linked documentation for possible reasons why this might occur. docs-url=https://vektra.github.io/mockery/v3.6/faq/#error-interface-not-found-in-source interface=ValueService package-path=github.com/opencloud-eu/opencloud/protogen/gen/opencloud/services/settings/v0 version=v3.6.1
       > make[1]: *** [Makefile:11: go-generate] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-opencloud-3.7.0.drv-0/source/protogen'
       > make: *** [Makefile:148: generate-prod] Error 1
       For full logs, run 'nix log /nix/store/6psilgv3qgpxpn81620m6v3fir3vf84r-opencloud-3.7.0.drv'.
```
