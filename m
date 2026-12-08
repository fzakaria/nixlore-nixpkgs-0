From: "xxxxdc" <xxxxdc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [26.05] fceux: backport CVE-2026-136918
Date: Tue, 08 Dec 2026 05:51:58 +0000
Message-ID: <599075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599075
X-GitHub-Login: xxxxdc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation for this change

https://github.com/NixOS/nixpkgs/issues/594139

https://github.com/TASEmulators/fceux/commit/d9132c2a37bf05e31b8a09f9ad938d46ff193bf1

## Things done

```json
{
  "CVE": "CVE-2026-136918",
  "Upstream": "https://github.com/TASEmulators/fceux/commit/d9132c2a37bf05e31b8a09f9ad938d46ff193bf1",
  "Tracking": "https://github.com/NixOS/nixpkgs/issues/594139",
  "Validation target": "release-26.05 / 2.6.6-unstable-2026-04-13",
  "Validation": {
    "applies_to_pinned_source": true,
    "reference_patch_byte_identical": true,
    "build": "pass",
    "startup": "pass",
    "ordinary_rom_run": "environment_blocked"
  },
  "Requested release branches": [
    "release-26.05"
  ],
  "Automation": [
    "ExPRESS",
    "OpenAI Codex (GPT-6)"
  ]
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599075
base-commit: d52d453cdc3018a71514dcd07dc4b0ca804d33e7
