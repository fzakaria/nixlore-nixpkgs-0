From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nextpnr, trellis: update to fix Boost 1.87+ compatibility
Date: Mon, 23 Feb 2026 17:29:53 +0000
Message-ID: <493397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493397
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update prjtrellis to e821bcbecdc997d71766836a200e16b27535a835
- Update prjtrellis-db to 015e0330630d7c238c0e4f2cdd9c8157eb78c54a
- Fixes build failure with Boost 1.87+ by removing dependency on boost_system.

## Things done

- Built on platform:
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/493397
base-commit: dd8ebfc7da33474b37667a0784255b4e6c2376f5
