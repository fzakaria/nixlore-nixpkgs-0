From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librenms: 26.8.1 -> 26.8.2
Date: Fri, 04 Sep 2026 09:51:01 +0000
Message-ID: <559843.patch.608baa184099@nixpkgs.nixlore.dev>
In-Reply-To: <559843@nixpkgs.nixlore.dev>
References: <559843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559843/commits/608baa184099b293af25a17f0e053dd622e91a5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librenms/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librenms/package.nix b/pkgs/by-name/li/librenms/package.nix
index 529e3d851cdf..50590ad75033 100644
--- a/pkgs/by-name/li/librenms/package.nix
+++ b/pkgs/by-name/li/librenms/package.nix
@@ -24,16 +24,16 @@ let
 in
 phpPackage.buildComposerProject2 rec {
   pname = "librenms";
-  version = "26.8.1";
+  version = "26.8.2";
 
   src = fetchFromGitHub {
     owner = "librenms";
     repo = "librenms";
     tag = version;
-    hash = "sha256-Cp05yXHiYj2RRxaRWxydxVuOnXJ5ren25XSt59rudkY=";
+    hash = "sha256-9rJ8OObSuP8+I/AIkyB5pk8yJsAxwAxYL5yBOrJ8VNc=";
   };
 
-  vendorHash = "sha256-GNdPN8JfaBjtq9vAekuXmLCj7qn5xMMignlSfkXcElo=";
+  vendorHash = "sha256-xxO/9u2pKzW0KLlQ99AgX8KwiRqWM3SVFcdYrGyZtjQ=";
 
   php = phpPackage;
 
