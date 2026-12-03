From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btrfs-auto-snapshot: 2.1.1 -> 2.1.2
Date: Thu, 03 Dec 2026 02:04:23 +0000
Message-ID: <596885.patch.c3e7661a8dd4@nixpkgs.nixlore.dev>
In-Reply-To: <596885@nixpkgs.nixlore.dev>
References: <596885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596885/commits/c3e7661a8dd49b0f1ff65b72e86d08427d05518c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/btrfs-auto-snapshot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bt/btrfs-auto-snapshot/package.nix b/pkgs/by-name/bt/btrfs-auto-snapshot/package.nix
index 698860a09c49..24cc9e8619ca 100644
--- a/pkgs/by-name/bt/btrfs-auto-snapshot/package.nix
+++ b/pkgs/by-name/bt/btrfs-auto-snapshot/package.nix
@@ -14,14 +14,14 @@
 }:
 assert syslogSupport -> util-linux != null;
 stdenv.mkDerivation rec {
-  version = "2.1.1";
+  version = "2.1.2";
   pname = "btrfs-auto-snapshot";
 
   src = fetchFromGitHub {
     owner = "hunleyd";
     repo = "btrfs-auto-snapshot";
     rev = "v${version}";
-    hash = "sha256-QpXD0u593BYONjscXSc7oZGUydygs/Hfk3A7MOpn8jQ=";
+    hash = "sha256-+BWQz19pmbqminHbz4Cu/q6/bsgQSsxJyFVCZq1gZyw=";
   };
 
   dontBuild = true;
