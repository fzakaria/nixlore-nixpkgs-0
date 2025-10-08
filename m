From: "htuscher" <htuscher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] onedump: init at 1.10.0
Date: Wed, 08 Oct 2025 22:03:43 +0000
Message-ID: <450085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450085
X-GitHub-Login: htuscher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Onedump is a database administration tool for streamlined backup and restore across multiple databases and storage destinations.

**Features:**
- Native MySQL dumper with zero dependencies
- Support for MySQL and PostgreSQL databases
- Multiple storage backends: AWS S3, Google Drive, Dropbox, SFTP, local
- MySQL binlog backup/restore and slow log parsing
- YAML-based configuration with S3 config loading support
- Cron scheduling and Slack notifications

## Changes

- Added `htuscher` to maintainers list
- Created package definition for onedump v1.10.0

## Test plan

- [ ] Built successfully on x86_64-linux
- [ ] Shell completions generate correctly
- [ ] Package metadata is complete

---

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/450085
base-commit: 4ec54e9efbbd1399a039f7161b4c4407c1813aef
