From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r10k: 5.0.0 -> 5.0.2, puppet-lint: 4.3.0 -> 5.1.1, pdk: 3.3.0 -> 3.4.0
Date: Mon, 23 Feb 2026 18:43:48 +0000
Message-ID: <493405.c3946615350@nixpkgs.nixlore.dev>
In-Reply-To: <493405@nixpkgs.nixlore.dev>
References: <493405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493405#issuecomment-3946615350
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes 2 MEDIUM CVEs in r10k dependencies: CVE-2025-61594 and CVE-2026-25765

```
┌─────────┬────────────────┬──────────┬────────┬───────────────────┬────────────────────────────────┬─────────────────────────────────────────────────────────┐
│ Library │ Vulnerability  │ Severity │ Status │ Installed Version │         Fixed Version          │                          Title                          │
├─────────┼────────────────┼──────────┼────────┼───────────────────┼────────────────────────────────┼─────────────────────────────────────────────────────────┤
│ faraday │ CVE-2026-25765 │ MEDIUM   │ fixed  │ 2.13.1            │ ~> 1.10.5, >= 2.14.1           │ Faraday: Faraday: Server-Side Request Forgery via       │
│         │                │          │        │                   │                                │ protocol-relative URLs                                  │
│         │                │          │        │                   │                                │ https://avd.aquasec.com/nvd/cve-2026-25765              │
├─────────┼────────────────┤          │        ├───────────────────┼────────────────────────────────┼─────────────────────────────────────────────────────────┤
│ uri     │ CVE-2025-61594 │          │        │ 1.0.3             │ ~> 0.12.5, ~> 0.13.3, >= 1.0.4 │ uri: URI module: Credential exposure via URI + operator │
│         │                │          │        │                   │                                │ https://avd.aquasec.com/nvd/cve-2025-61594              │
└─────────┴────────────────┴──────────┴────────┴───────────────────┴────────────────────────────────┴─────────────────────────────────────────────────────────┘
```
