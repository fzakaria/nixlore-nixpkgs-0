From: "xxxxdc" <xxxxdc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gokapi: backport CVE-2026-138383
Date: Tue, 08 Dec 2026 06:08:04 +0000
Message-ID: <599078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599078
X-GitHub-Login: xxxxdc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation for this change

https://github.com/NixOS/nixpkgs/issues/596237

https://github.com/Forceu/Gokapi/commit/88827deda9637ea1bc0706bf18f8d22343814fce

## Things done

```json
{
  "CVE": "CVE-2026-138383",
  "Upstream": "https://github.com/Forceu/Gokapi/commit/88827deda9637ea1bc0706bf18f8d22343814fce",
  "Tracking": "https://github.com/NixOS/nixpkgs/issues/596237",
  "Validation target": "release-26.11 / 2.2.4",
  "Validation": {
    "build": "pass",
    "ordinary_local_check": "Version command",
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
GitHub: https://github.com/NixOS/nixpkgs/pull/599078
base-commit: 61dc7cdb98d644b35375102d60dae53c541bbb2a
