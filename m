From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmdbinspect: 2.0.0 -> 2.1.0
Date: Wed, 25 Nov 2026 07:09:56 +0000
Message-ID: <592865.patch.d349b56c74d8@nixpkgs.nixlore.dev>
In-Reply-To: <592865@nixpkgs.nixlore.dev>
References: <592865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592865/commits/d349b56c74d8ffe9cb48efd6e3a62fa1b8c71d16
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmdbinspect/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mm/mmdbinspect/package.nix b/pkgs/by-name/mm/mmdbinspect/package.nix
index d5fef634cf35..5c0e6307749c 100644
--- a/pkgs/by-name/mm/mmdbinspect/package.nix
+++ b/pkgs/by-name/mm/mmdbinspect/package.nix
@@ -6,17 +6,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "mmdbinspect";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "maxmind";
     repo = "mmdbinspect";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3QEk8glTtUd1BACKNKNjli8cI8qsdGMeFb9fVVAbLSs=";
+    hash = "sha256-mDBdKZzHKJz2uhqFcK/IQSAHf1KHijsbgve8aymALIA=";
     fetchSubmodules = true;
   };
 
-  vendorHash = "sha256-qQTllOx1GRKven+zItnU9Uf0l9HfRt5b6YkloJSrDKk=";
+  vendorHash = "sha256-iYrI2NJohPs7s5KMvw22buaw9OchvwPLKe6Ev8ESuw8=";
+
+  subPackages = [ "cmd/mmdbinspect" ];
 
   ldflags = [
     "-s"
