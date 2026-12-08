From: "xxxxdc" <xxxxdc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fontforge: backport CVE-2026-139880
Date: Tue, 08 Dec 2026 06:12:47 +0000
Message-ID: <599080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599080
X-GitHub-Login: xxxxdc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation for this change

https://github.com/NixOS/nixpkgs/issues/596256

https://github.com/fontforge/fontforge/commit/fc1f2ba2f7a997b2d1e62beb77c849210a2af506

## Things done

```json
{
  "CVE": "CVE-2026-139880",
  "Upstream": "https://github.com/fontforge/fontforge/commit/fc1f2ba2f7a997b2d1e62beb77c849210a2af506",
  "Tracking": "https://github.com/NixOS/nixpkgs/issues/596256",
  "Validation target": "release-26.11 / 20251009",
  "Validation": {
    "build": "pass",
    "ordinary_local_check": "Ordinary PCF glyph import",
    "ordinary_local_check_outcome": "pass"
  },
  "Requested release branches": [
    "release-26.05",
    "release-26.11"
  ],
  "Automation": [
    "ExPRESS",
    "OpenAI Codex (GPT-6)"
  ]
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599080
base-commit: d3f0b1b920550bfdd2cb17d56acdf28304a6e2d4
