From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circleci-cli: 1.20.0 -> 1.23.0
Date: Fri, 11 Dec 2026 09:14:31 +0000
Message-ID: <600693.patch.d9bab067b974@nixpkgs.nixlore.dev>
In-Reply-To: <600693@nixpkgs.nixlore.dev>
References: <600693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600693/commits/d9bab067b974597810ec58b3a343fa311be15590
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/circleci-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ci/circleci-cli/package.nix b/pkgs/by-name/ci/circleci-cli/package.nix
index e242b7dc3647..1df9bc4e5c8b 100644
--- a/pkgs/by-name/ci/circleci-cli/package.nix
+++ b/pkgs/by-name/ci/circleci-cli/package.nix
@@ -10,7 +10,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "circleci-cli";
-  version = "1.20.0";
+  version = "1.23.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ buildGo127Module (finalAttrs: {
     owner = "CircleCI-Public";
     repo = "circleci-cli";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-l1RJ9pB5BRSBzhuAV/Fe6Z7Of4SygsEKDeaydcivSY0=";
+    sha256 = "sha256-vyT0JDbyXsT5uFGHd5WGDa3hJYuZlgtWg2XKCGh1fTY=";
   };
 
-  vendorHash = "sha256-cABsIdsrAYbP7YZtDIMHFaofNgxRerx0dBg7wX9W6cs=";
+  vendorHash = "sha256-2KTK8Xp2ZBRGJImko0j/HG9S21g6t6Q9RNarQiSMBjw=";
 
   subPackages = [ "cmd/circleci" ];
 
