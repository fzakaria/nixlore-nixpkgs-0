From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages: bump CUDA redists to newest patch versions
Date: Thu, 17 Sep 2026 16:22:10 +0000
Message-ID: <564277.patch.719d0d9f76cb@nixpkgs.nixlore.dev>
In-Reply-To: <564277@nixpkgs.nixlore.dev>
References: <564277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564277/commits/719d0d9f76cba2b6f210478886c060eda8330283
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../manifests/cuda/redistrib_12.8.1.json      | 1061 ---------------
 .../manifests/cuda/redistrib_12.8.2.json      | 1061 +++++++++++++++
 .../manifests/cuda/redistrib_12.9.1.json      | 1151 -----------------
 .../manifests/cuda/redistrib_12.9.2.json      | 1151 +++++++++++++++++
 .../manifests/cuda/redistrib_13.1.1.json      | 1098 ----------------
 .../manifests/cuda/redistrib_13.1.2.json      | 1098 ++++++++++++++++
 .../manifests/cuda/redistrib_13.2.1.json      | 1122 ----------------
 .../manifests/cuda/redistrib_13.2.2.json      | 1122 ++++++++++++++++
 .../manifests/cuda/redistrib_13.3.0.json      | 1026 ---------------
 .../manifests/cuda/redistrib_13.3.1.json      | 1038 +++++++++++++++
 .../manifests/cuda/redistrib_13.4.1.json      | 1085 ----------------
 .../manifests/cuda/redistrib_13.4.2.json      | 1085 ++++++++++++++++
 pkgs/top-level/cuda-packages.nix              |   12 +-
 13 files changed, 6561 insertions(+), 6549 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_12.8.1.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_12.8.2.json
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_12.9.1.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_12.9.2.json
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.1.1.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.1.2.json
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.2.1.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.2.2.json
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.3.0.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.3.1.json
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.4.1.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.4.2.json

[nixlore: this patch is 634719 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_12.8.1.json b/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_12.8.1.json
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_12.8.2.json b/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_12.8.2.json
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_12.9.1.json b/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_12.9.1.json
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_12.9.2.json b/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_12.9.2.json
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.1.1.json b/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.1.1.json
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.1.2.json b/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.1.2.json
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.2.1.json b/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.2.1.json
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.2.2.json b/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.2.2.json
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.3.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.3.0.json
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.3.1.json b/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.3.1.json
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.4.1.json b/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.4.1.json
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.4.2.json b/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.4.2.json
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/719d0d9f76cba2b6f210478886c060eda8330283.patch
