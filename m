From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mkchromecast-unstable: 2022-10-31 -> 2025-12-21
Date: Sun, 21 Dec 2025 20:05:37 +0000
Message-ID: <473070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473070
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Updates mkchromecast to the latest upstream commit (2025-06-01)
- Migrates runtime dependency from `youtube-dl` to `yt-dlp`
- Adds patch from upstream PR https://github.com/muammar/mkchromecast/pull/480 to update README documentation

## Details
The upstream codebase was updated to use `yt-dlp` instead of `youtube-dl` in July 2024, but the README still referenced the old tool. This update:
1. Updates to the latest commit (6e583366ae23b56a33c1ad4ca164e04d64174538)
2. Replaces `youtube-dl` with `yt-dlp` in the package dependencies
3. Applies a patch to sync README documentation with the codebase changes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/473070
base-commit: 4420c74f96435aed92863b1d3ab693f6eaf51844
