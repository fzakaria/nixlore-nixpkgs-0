From: "whexy" <whexy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hidden-bar: 1.9 -> 1.10
Date: Wed, 06 May 2026 13:41:02 +0000
Message-ID: <517313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517313
X-GitHub-Login: whexy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates hidden-bar from 1.9 to 1.10.

Upstream changed the macOS release artifact from dmg to zip, so this switches the unpacker from `undmg` to `unzip`.

Release: https://github.com/dwarvesf/hidden/releases/tag/v1.10

Tested on macOS: built successfully with sandboxing and launched the app.

## Things done

- [x] Tested using sandboxing
- [x] Built on platform(s)
  - [x] aarch64-darwin
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Meets Nixpkgs contribution standards

---
GitHub: https://github.com/NixOS/nixpkgs/pull/517313
base-commit: bd5d476c1d48d152efd21d2e8e2c5f0cab4f201f
