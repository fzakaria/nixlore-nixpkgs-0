From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] john: 1.9.0-Jumbo-1-unstable-2026-08-02 -> 1.9.0-Jumbo-1-unstable-2026-09-30
Date: Sun, 11 Oct 2026 03:43:59 +0000
Message-ID: <572681.patch.a6b0c70a65f6@nixpkgs.nixlore.dev>
In-Reply-To: <572681@nixpkgs.nixlore.dev>
References: <572681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572681/commits/a6b0c70a65f6a6222fe3b6d15d49e1ee04571b2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/john/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jo/john/package.nix b/pkgs/by-name/jo/john/package.nix
index fec02f08bc75..f9154d229090 100644
--- a/pkgs/by-name/jo/john/package.nix
+++ b/pkgs/by-name/jo/john/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation {
   pname = "john";
-  version = "1.9.0-Jumbo-1-unstable-2026-08-02";
+  version = "1.9.0-Jumbo-1-unstable-2026-09-30";
 
   src = fetchFromGitHub {
     owner = "openwall";
     repo = "john";
-    rev = "9a336d800a091bec9650c29282485145f31c9ffc";
-    hash = "sha256-6UM2C1nyo6a/3fjgRjWE+4foaUf/SNrjDrVoGGL+XIA=";
+    rev = "302f527093210d46b8d0de5c75245765f17d4806";
+    hash = "sha256-oeCEgBOPHqxlBgIOR0SAfW2v7LXiWUNn399/ZyT7h1Y=";
   };
 
   patches = lib.optionals withOpenCL [
