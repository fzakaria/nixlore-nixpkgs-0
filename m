From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "warning: Git not found ; cannot figure out revision" on nixos-rebuild
Date: Wed, 19 Nov 2025 04:47:49 +0000
Message-ID: <463082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463082
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If your system does not have ``git`` in the environment, then nixos-rebuild prints this warning:
```
warning: Git not found; cannot figure out revision of '/nix/store/nwkl6qniwivgslnp5mg4mj1m0aagpm25-nixos/nixos'
```

This happens on nixos-unstable as of today. I suppose most people have Git installed system-wide, so this issue has gone undetected. Should nixos-rebuild depend on git instead, so that it can always find the revision regardless whether the user has git installed?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/463082
