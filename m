From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] govulncheck: 1.9.0 -> 1.10.0
Date: Wed, 18 Nov 2026 13:22:46 +0000
Message-ID: <589917.patch.4cbb146e9e22@nixpkgs.nixlore.dev>
In-Reply-To: <589917@nixpkgs.nixlore.dev>
References: <589917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589917/commits/4cbb146e9e220e7c6259cef3238345ce8b914422
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/govulncheck/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/govulncheck/package.nix b/pkgs/by-name/go/govulncheck/package.nix
index 8872dca1b8da..e237ee04d225 100644
--- a/pkgs/by-name/go/govulncheck/package.nix
+++ b/pkgs/by-name/go/govulncheck/package.nix
@@ -8,13 +8,13 @@
 
 buildGoLatestModule (finalAttrs: {
   pname = "govulncheck";
-  version = "1.9.0";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "golang";
     repo = "vuln";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XChu+f2RVp9flyk6R7n090Xbcgzi2ThQPuTqktkOC+U=";
+    hash = "sha256-bpf9bf5D9nMet3wikioU/fRchzE6R0bQ9ErO0FGKQ7Q=";
   };
 
   patches = [
@@ -24,7 +24,7 @@ buildGoLatestModule (finalAttrs: {
     })
   ];
 
-  vendorHash = "sha256-vPBwW2DtmJbX1UeJeC3J8wnRvq9+C/XDazbsXKkHkaQ=";
+  vendorHash = "sha256-tVHoUdJKPlSxYvUkKPAF9DLqFlc/IsdwVFtIJpZ9N7E=";
 
   subPackages = [
     "cmd/govulncheck"
