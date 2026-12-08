From: "xxxxdc" <xxxxdc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libical: backport CVE-2026-136199
Date: Tue, 08 Dec 2026 06:17:43 +0000
Message-ID: <599081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599081
X-GitHub-Login: xxxxdc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation for this change

https://github.com/NixOS/nixpkgs/issues/594183

https://github.com/libical/libical/commit/3b537b37f2b3ead5284453b9b69d1617d8224cdf

## Things done

```json
{
  "CVE": "CVE-2026-136199",
  "Upstream": "https://github.com/libical/libical/commit/3b537b37f2b3ead5284453b9b69d1617d8224cdf",
  "Tracking": "https://github.com/NixOS/nixpkgs/issues/594183",
  "Validation target": "release-26.11 / 3.0.20",
  "Validation": {
    "build": "pass",
    "ordinary_local_check": "Ordinary calendar parsing",
    "ordinary_local_check_outcome": "pass"
  },
  "Requested release branches": [
    "release-26.05",
    "release-26.11"
  ],
  "Automation": [
    "ExPRESS",
    "OpenAI Codex (GPT-6)",
    "OpenAI GPT-6 Astra"
  ]
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599081
base-commit: d3f0b1b920550bfdd2cb17d56acdf28304a6e2d4
