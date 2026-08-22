From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pg_checksums: 1.3 -> 1.4
Date: Sat, 22 Aug 2026 00:35:55 +0000
Message-ID: <555261.patch.801eebd00c08@nixpkgs.nixlore.dev>
In-Reply-To: <555261@nixpkgs.nixlore.dev>
References: <555261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555261/commits/801eebd00c08e243334f09c41f62b903e919e9e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pg_checksums/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pg_checksums/package.nix b/pkgs/by-name/pg/pg_checksums/package.nix
index e4e71ae8728b..12cfcb8c824b 100644
--- a/pkgs/by-name/pg/pg_checksums/package.nix
+++ b/pkgs/by-name/pg/pg_checksums/package.nix
@@ -9,13 +9,13 @@
 
 clangStdenv.mkDerivation rec {
   pname = "pg_checksums";
-  version = "1.3";
+  version = "1.4";
 
   src = fetchFromGitHub {
     owner = "credativ";
     repo = "pg_checksums";
     rev = version;
-    sha256 = "sha256-iPgiiOxj3EDK7uf0D94oZSGz3RQbK3yEvdKNCW2Q1N0=";
+    sha256 = "sha256-CXWJroUkp6g1g0T5skx8P5rZyv1Pvzb/DQ7ezuDNi7s=";
   };
 
   nativeBuildInputs = [
