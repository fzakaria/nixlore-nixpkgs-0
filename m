From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: asdf-vm: 0.20.1 build broken as upstream tag does not exist
Date: Thu, 24 Sep 2026 05:15:52 +0000
Message-ID: <566395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566395
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

`asdf-vm` was bumped to 0.20.1 in #565752, but `v0.20.1` disappeared as a GitHub release on [asdf-vm/asdf](https://github.com/asdf-vm/asdf/releases). The source fetch fails with HTTP 404:

```
trying https://github.com/asdf-vm/asdf/archive/refs/tags/v0.20.1.tar.gz
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
```

The release sequence is: `v0.20.0` (2026-07-07) → `v0.20.2` (2026-09-22). There is no `v0.20.1`.

## Fix

Bump to `v0.20.2` (the current latest release).

- Source hash: `sha256-HJRNRA98MIOEF/Q3I+cGUL8kH904j3/msI+FGDbRH7A=`
- Vendor hash: `sha256-ompvvNzfJetcKCRueJxXALiN0rOQwSiytTHJcVXFEOo=` (unchanged)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/566395
