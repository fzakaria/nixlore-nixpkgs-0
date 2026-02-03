From: "turian" <turian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_go_1.25.1_=E2=86=92_1.25.6?=
Date: Tue, 03 Feb 2026 10:33:33 +0000
Message-ID: <486520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486520
X-GitHub-Login: turian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

The current go package on nixpkgs-unstable is version 1.25.1. The latest upstream version is 1.25.6.

## Motivation

Some packages (e.g., `github.com/dolthub/driver`) now require Go 1.25.6+ in their `go.mod`:
```
go: go.mod requires go >= 1.25.6 (running go 1.25.1; GOTOOLCHAIN=local)
```

This prevents building Go projects with these dependencies using nixpkgs' buildGoModule.

## Version Information

- **Current version in nixpkgs-unstable:** 1.25.1
- **Latest upstream version:** 1.25.6
- **Upstream release:** https://go.dev/dl/

## Additional Context

Related to #456759 (closed) which noted version discrepancies between branches.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/486520
