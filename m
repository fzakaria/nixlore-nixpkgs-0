From: "florianow" <florianow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?opencode:_1.3.2_=E2=86=92_1.3.9_(fixes_GitHub_Copilot_token_ref?= =?utf-8?q?resh)?=
Date: Tue, 31 Mar 2026 08:51:15 +0000
Message-ID: <505233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505233
X-GitHub-Login: florianow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

The current opencode package is at version 1.3.2, but 1.3.9 is available on npm.

## Reason for update

Version 1.3.2 has a bug where GitHub Copilot OAuth tokens don't persist across sessions, requiring users to re-authenticate with `/connect` every time they open a new terminal/tmux session.

This was fixed in later versions. Related issues in the opencode repo:
- https://github.com/anomalyco/opencode/issues/18935 (GitHub Copilot Enterprise 400 Bad Request - closed/fixed)
- https://github.com/anomalyco/opencode/issues/18782 (fix: add token exchange and editor headers for corporate network compatibility)

## Current version

```
$ opencode --version
1.3.2
```

## Requested version

1.3.9 (latest on npm)

## Additional context

The package uses `buildBunPackage`, so updating requires bumping both the source hash and `npmDepsHash`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505233
