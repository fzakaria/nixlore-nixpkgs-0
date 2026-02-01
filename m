From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cyclonedx-gomod: 1.9.0 -> 1.10.0
Date: Sun, 01 Feb 2026 00:37:07 +0000
Message-ID: <485775.patch.c7cb2b86736a@nixpkgs.nixlore.dev>
In-Reply-To: <485775@nixpkgs.nixlore.dev>
References: <485775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485775/commits/c7cb2b86736a60b80143d433a2afba7edd2ece4a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyclonedx-gomod/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cy/cyclonedx-gomod/package.nix b/pkgs/by-name/cy/cyclonedx-gomod/package.nix
index 5714b054c5c4..c0f82f762b70 100644
--- a/pkgs/by-name/cy/cyclonedx-gomod/package.nix
+++ b/pkgs/by-name/cy/cyclonedx-gomod/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "cyclonedx-gomod";
-  version = "1.9.0";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "CycloneDX";
     repo = "cyclonedx-gomod";
     tag = "v${version}";
-    hash = "sha256-iD8mDqQl18ufJBoRkpqYZc+I259HfnFNp29guvBtGDk=";
+    hash = "sha256-x0/Sei1uY8dDTYCFOgI2e6pe/5BjXLgt8YKKvSMBG4I=";
   };
 
-  vendorHash = "sha256-Yw+lci0vBDWeJVjOX83LKNb7afcsIK/AC5GZPRSzcdo=";
+  vendorHash = "sha256-x2aP+tGG5cn7ePeIbo+3XuPdWTScdY4dYvEKSJjxoSo=";
 
   ldflags = [
     "-w"
