From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rocmPackages.meta.release-packagePlatforms: regenerate
Date: Sat, 29 Nov 2025 15:46:51 +0000
Message-ID: <466297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466297
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will make hydra build the ROCm-flavored kdenlive package and
others.

I regenerated the file using:
```sh
cd pkgs/development/rocm-modules/6
./release-attrPaths-gen.sh
```
This needs *a lot* of memory -- I have 32GiB of RAM and needed to exit all GUI applications for it to complete without OOM.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/466297
base-commit: 2a6c26188bdfb6235cb4c515988df91059b9910e
