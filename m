From: "zexk" <zexk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zetui: init at 0.1.0
Date: Wed, 27 May 2026 03:15:50 +0000
Message-ID: <524673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524673
X-GitHub-Login: zexk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

C89 single-header TUI library with Zig bindings. Builds a static library, installs the header, and includes example binaries.

Tested on x86_64-linux.

- `nix-build -A zetui` passes
- outputs: `lib/libzetui.a`, `include/zetui.h`, example binaries under `bin/`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/524673
base-commit: e81b635575fe68ab590514be3bd3c1674fe6bc2d
