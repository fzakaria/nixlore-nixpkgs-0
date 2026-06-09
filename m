From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btrfs-auto-snapshot: 2.0.4 -> 2.1.1
Date: Tue, 09 Jun 2026 21:35:57 +0000
Message-ID: <530095.patch.36d6ddd4dc71@nixpkgs.nixlore.dev>
In-Reply-To: <530095@nixpkgs.nixlore.dev>
References: <530095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530095/commits/36d6ddd4dc712b47c3c92a951203ce593b6cea79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/btrfs-auto-snapshot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bt/btrfs-auto-snapshot/package.nix b/pkgs/by-name/bt/btrfs-auto-snapshot/package.nix
index b31fb3f9b475..698860a09c49 100644
--- a/pkgs/by-name/bt/btrfs-auto-snapshot/package.nix
+++ b/pkgs/by-name/bt/btrfs-auto-snapshot/package.nix
@@ -14,14 +14,14 @@
 }:
 assert syslogSupport -> util-linux != null;
 stdenv.mkDerivation rec {
-  version = "2.0.4";
+  version = "2.1.1";
   pname = "btrfs-auto-snapshot";
 
   src = fetchFromGitHub {
     owner = "hunleyd";
     repo = "btrfs-auto-snapshot";
     rev = "v${version}";
-    hash = "sha256-QpuwkGaYAkpu5hYyb360Mr5tHsZc2LzMlKtpS8CyyhI=";
+    hash = "sha256-QpXD0u593BYONjscXSc7oZGUydygs/Hfk3A7MOpn8jQ=";
   };
 
   dontBuild = true;
