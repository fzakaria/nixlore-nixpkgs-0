From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] templ: 0.3.1001 -> 0.3.1020
Date: Mon, 08 Jun 2026 14:07:50 +0000
Message-ID: <518724.c4649819602@nixpkgs.nixlore.dev>
In-Reply-To: <518724@nixpkgs.nixlore.dev>
References: <518724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518724#issuecomment-4649819602
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks ldap-manager

```
Running phase: buildPhase
(!) templ version check: generator v0.3.1020 is newer than templ version v0.3.1001 found in go.mod file, consider running `go get -u github.com/a-h/templ` to upgrade
(✓) Post-generation event received, processing... [ updates=19 needsRestart=true needsBrowserReload=true ]
(✓) Complete [ updates=19 duration=159.50567ms ]
Building subPackage ./cmd/ldap-manager
# github.com/netresearch/ldap-manager/internal/web/templates
internal/web/templates/base_v2_templ.go:76:51: undefined: templ.ResolveAttributeValue
internal/web/templates/computers_v2_templ.go:123:53: undefined: templ.ResolveAttributeValue
internal/web/templates/computers_v2_templ.go:163:52: undefined: templ.ResolveAttributeValue
internal/web/templates/computers_v2_templ.go:244:52: undefined: templ.ResolveAttributeValue
internal/web/templates/computers_v2_templ.go:257:52: undefined: templ.ResolveAttributeValue
internal/web/templates/computers_v2_templ.go:270:52: undefined: templ.ResolveAttributeValue
internal/web/templates/computers_v2_templ.go:283:52: undefined: templ.ResolveAttributeValue
internal/web/templates/computers_v2_templ.go:309:52: undefined: templ.ResolveAttributeValue
internal/web/templates/computers_v2_templ.go:322:52: undefined: templ.ResolveAttributeValue
internal/web/templates/computers_v2_templ.go:335:52: undefined: templ.ResolveAttributeValue
internal/web/templates/computers_v2_templ.go:335:52: too many errors
```
