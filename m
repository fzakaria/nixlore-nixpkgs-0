From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] {klayout, python3Packages.klayout, python3Packages.kfactory, python3Packages.gdsfactory}: update
Date: Sat, 28 Mar 2026 12:42:37 +0000
Message-ID: <504362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504362
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/KLayout/klayout/releases/tag/v0.30.7)

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Python was tested with:
```
nix-shell -p "python3.withPackages (ps: [ ps.klayout ])" -I nixpkgs=.   --run "python3 -c 'import klayout.db as db; print(f\"KLayout Module Version: {db.__version__}\")'"
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504362
base-commit: ca9f1c9c102adbd4ffab62421a8cddda3f310895
