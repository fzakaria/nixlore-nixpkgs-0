From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mistral-vibe: nuke store reference in comment
Date: Tue, 06 Jan 2026 02:47:12 +0000
Message-ID: <477343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477343
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hardcoded store path caused fetchFromGitHub to fail when fetching nixpkgs with the error:

```
error: the fixed-output derivation '/nix/store/k9blc69hymk2mhl0fyhbhr8rgv4rcn84-source.drv' must not reference store paths but 1 such references were found:
         /nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3
```

See https://github.com/NixOS/nixpkgs/pull/474854#discussion_r2663391139

---
GitHub: https://github.com/NixOS/nixpkgs/pull/477343
base-commit: 5880aafbb31ad531f8331e6c053c8c7436e1e95b
