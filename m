From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] bazel_6: drop
Date: Tue, 19 Aug 2025 20:53:26 +0000
Message-ID: <435096.patch.95cfbc3383cc@nixpkgs.nixlore.dev>
In-Reply-To: <435096@nixpkgs.nixlore.dev>
References: <435096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435096/commits/95cfbc3383cc7b7680fc4c5c74ea8e0ffdaf5d42
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jaxlib/default.nix         |    9 +-
 .../tensorflow-probability/default.nix        |    8 +-
 .../bazel/bazel_6/actions_path.patch          |   41 -
 .../bazel/bazel_6/darwin_sleep.patch          |   56 -
 .../build-managers/bazel/bazel_6/default.nix  |  855 -------
 .../bazel/bazel_6/java_toolchain.patch        |   33 -
 .../bazel/bazel_6/nix-hacks.patch             |   40 -
 .../build-managers/bazel/bazel_6/no-arc.patch |   42 -
 .../bazel/bazel_6/src-deps.json               | 2269 -----------------
 .../bazel/bazel_6/strict_proto_deps.patch     |   21 -
 .../bazel/bazel_6/upb-clang16.patch           |   30 -
 .../bazel/bazel_6/update-srcDeps.py           |   54 -
 pkgs/top-level/aliases.nix                    |    1 +
 pkgs/top-level/all-packages.nix               |    8 -
 14 files changed, 14 insertions(+), 3453 deletions(-)
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_6/actions_path.patch
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_6/darwin_sleep.patch
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_6/java_toolchain.patch
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_6/nix-hacks.patch
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_6/no-arc.patch
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_6/src-deps.json
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_6/strict_proto_deps.patch
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_6/upb-clang16.patch
 delete mode 100755 pkgs/development/tools/build-managers/bazel/bazel_6/update-srcDeps.py

[nixlore: this patch is 272064 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
diff --git a/pkgs/development/python-modules/tensorflow-probability/default.nix b/pkgs/development/python-modules/tensorflow-probability/default.nix
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/actions_path.patch b/pkgs/development/tools/build-managers/bazel/bazel_6/actions_path.patch
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/darwin_sleep.patch b/pkgs/development/tools/build-managers/bazel/bazel_6/darwin_sleep.patch
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/java_toolchain.patch b/pkgs/development/tools/build-managers/bazel/bazel_6/java_toolchain.patch
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/nix-hacks.patch b/pkgs/development/tools/build-managers/bazel/bazel_6/nix-hacks.patch
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/no-arc.patch b/pkgs/development/tools/build-managers/bazel/bazel_6/no-arc.patch
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/src-deps.json b/pkgs/development/tools/build-managers/bazel/bazel_6/src-deps.json
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/strict_proto_deps.patch b/pkgs/development/tools/build-managers/bazel/bazel_6/strict_proto_deps.patch
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/upb-clang16.patch b/pkgs/development/tools/build-managers/bazel/bazel_6/upb-clang16.patch
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/update-srcDeps.py b/pkgs/development/tools/build-managers/bazel/bazel_6/update-srcDeps.py
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/95cfbc3383cc7b7680fc4c5c74ea8e0ffdaf5d42.patch
