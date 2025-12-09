From: "anntnzrb" <anntnzrb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ioping: 1.2 -> 1.3
Date: Tue, 09 Dec 2025 04:35:45 +0000
Message-ID: <469179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469179
X-GitHub-Login: anntnzrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Update ioping from 1.2 to 1.3
- Remove netdata patch (PR #41 was closed by upstream, never merged) that no longer applies

## Testing

- [x] Built on x86_64-linux
- [x] `ioping -v` shows version 1.3
- [x] `ioping -c 3 /tmp` works correctly

## Release notes

https://github.com/koct9i/ioping/releases/tag/v1.3

---
GitHub: https://github.com/NixOS/nixpkgs/pull/469179
base-commit: c68642058cba51b619505c441139aed347031f23
