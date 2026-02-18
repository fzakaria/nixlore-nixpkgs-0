From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] markdownlint-cli2: 0.20.0 -> 0.21.0
Date: Wed, 18 Feb 2026 20:23:04 +0000
Message-ID: <491857.c3923006601@nixpkgs.nixlore.dev>
In-Reply-To: <491857@nixpkgs.nixlore.dev>
References: <491857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491857#issuecomment-3923006601
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fixes CVE-2026-2327 in markdown-it dependency:

```
┌─────────────┬───────────────┬──────────┬────────┬───────────────────┬───────────────┬─────────────────────────────────────────────────────────┐
│   Library   │ Vulnerability │ Severity │ Status │ Installed Version │ Fixed Version │                          Title                          │
├─────────────┼───────────────┼──────────┼────────┼───────────────────┼───────────────┼─────────────────────────────────────────────────────────┤
│ markdown-it │ CVE-2026-2327 │ MEDIUM   │ fixed  │ 14.1.0            │ 14.1.1        │ markdown-it: markdown-it: Denial of Service via Regular │
│             │               │          │        │                   │               │ Expression Denial of Service in...                      │
│             │               │          │        │                   │               │ https://avd.aquasec.com/nvd/cve-2026-2327               │
└─────────────┴───────────────┴──────────┴────────┴───────────────────┴───────────────┴─────────────────────────────────────────────────────────┘
```
