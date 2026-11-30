From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circleci-cli: 1.18.0 -> 1.20.0
Date: Mon, 30 Nov 2026 23:53:00 +0000
Message-ID: <595858.patch.3124073dcbb0@nixpkgs.nixlore.dev>
In-Reply-To: <595858@nixpkgs.nixlore.dev>
References: <595858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595858/commits/3124073dcbb0b3e871f93b74e936157d9f45e6e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/circleci-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/circleci-cli/package.nix b/pkgs/by-name/ci/circleci-cli/package.nix
index 071e863661e0..e242b7dc3647 100644
--- a/pkgs/by-name/ci/circleci-cli/package.nix
+++ b/pkgs/by-name/ci/circleci-cli/package.nix
@@ -10,7 +10,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "circleci-cli";
-  version = "1.18.0";
+  version = "1.20.0";
 
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ buildGo127Module (finalAttrs: {
     owner = "CircleCI-Public";
     repo = "circleci-cli";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-8YeIVESwSNOzkznEh/nfx6mVwaVJkoERuOTkm9u59Ac=";
+    sha256 = "sha256-l1RJ9pB5BRSBzhuAV/Fe6Z7Of4SygsEKDeaydcivSY0=";
   };
 
   vendorHash = "sha256-cABsIdsrAYbP7YZtDIMHFaofNgxRerx0dBg7wX9W6cs=";
