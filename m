From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conftest: 0.70.1 -> 0.71.0
Date: Sun, 04 Oct 2026 17:38:32 +0000
Message-ID: <570227.patch.cad50a17ed0a@nixpkgs.nixlore.dev>
In-Reply-To: <570227@nixpkgs.nixlore.dev>
References: <570227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570227/commits/cad50a17ed0aabe9a655c12718b90af0fb72abe6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conftest/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/conftest/package.nix b/pkgs/by-name/co/conftest/package.nix
index fc5dbdbe9f54..77be3c711619 100644
--- a/pkgs/by-name/co/conftest/package.nix
+++ b/pkgs/by-name/co/conftest/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "conftest";
-  version = "0.70.1";
+  version = "0.71.0";
 
   __darwinAllowLocalNetworking = true; # required for tests
 
@@ -19,9 +19,9 @@ buildGoModule (finalAttrs: {
     owner = "open-policy-agent";
     repo = "conftest";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2BkPRIpHHzSXi0IyteeODr9L3IEZDLr0jqfNRrEFxMA=";
+    hash = "sha256-7nz+0NRoGPnY+u6Sj7l//z/i4vW1S173AoUDIS0LuaI=";
   };
-  vendorHash = "sha256-iZfZO52bjqPkndQtSGjoDZgxgYr8wnnVF9go9caln1s=";
+  vendorHash = "sha256-ie0U9LkqZgVhduIIvJ9Mp1VljgEKyW3FWtQ/1mF/DIg=";
 
   ldflags = [
     "-s"
