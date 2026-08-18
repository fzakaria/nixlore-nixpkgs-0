From: "benthecarman" <benthecarman@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightning-loop: 0.33.2-beta -> 0.34.0-beta
Date: Tue, 18 Aug 2026 20:25:07 +0000
Message-ID: <554049.patch.ce6376cae638@nixpkgs.nixlore.dev>
In-Reply-To: <554049@nixpkgs.nixlore.dev>
References: <554049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554049/commits/ce6376cae638d633e6b6aa704244115ec870c572
X-GitHub-Login: benthecarman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightning-loop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lightning-loop/package.nix b/pkgs/by-name/li/lightning-loop/package.nix
index a31298220176..01eaf60cb978 100644
--- a/pkgs/by-name/li/lightning-loop/package.nix
+++ b/pkgs/by-name/li/lightning-loop/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "lightning-loop";
-  version = "0.33.2-beta";
+  version = "0.34.0-beta";
 
   src = fetchFromGitHub {
     owner = "lightninglabs";
     repo = "loop";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-NdwXEm5sj+Y5CPT9y658B6NTbM7heco5gLotyjBdg9c=";
+    hash = "sha256-PR5LUqeN1f1XpL9woAZV4foimtFILyZsRKVfhLBf+fQ=";
   };
 
-  vendorHash = "sha256-2/T/rt1Q86tyzNOiweuDLEAUiSoYTRf/RiERV6MBmZg=";
+  vendorHash = "sha256-2563+dXeV81PnBc0FAzUNTKvnwYooKVPGQZdcp5O9Lg=";
 
   subPackages = [
     "cmd/loop"
