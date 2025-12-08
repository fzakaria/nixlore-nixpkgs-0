From: "Stzx" <silence.m@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 6.17.10 -> 6.17.11 - Changelog: https://dl.xanmod.org/changelog/6.17/ChangeLog-6.17.11-xanmod1.gz - Diff: https://gitlab.com/xanmod/linux/-/compare/6.17.10-xanmod1..6.17.11-xanmod1?from_project_id=51590166
Date: Mon, 08 Dec 2025 05:08:33 +0000
Message-ID: <468873.patch.93408472fca8@nixpkgs.nixlore.dev>
In-Reply-To: <468873@nixpkgs.nixlore.dev>
References: <468873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468873/commits/93408472fca872467911e27ee8f88a521b975311
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 3c0f0d8a5b98..f1737bdb50e0 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "6.17.10";
-      hash = "sha256-Y6WsimtxzT6SutR040tUK+fVNnxnACtiyA3DF+iiPVM=";
+      version = "6.17.11";
+      hash = "sha256-NJQ67MOjFMScwECxQd00F3SZ+kITbuBp/3imNXdUqlQ=";
     };
   };
 
