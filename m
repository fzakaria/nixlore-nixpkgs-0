From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] emacsPackages.manualPackages.straight: 0-unstable-2025-01-30 -> 0-unstable-2025-11-21
Date: Sat, 06 Dec 2025 11:27:56 +0000
Message-ID: <468382.patch.dd49658c3004@nixpkgs.nixlore.dev>
In-Reply-To: <468382@nixpkgs.nixlore.dev>
References: <468382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468382/commits/dd49658c3004669850b1d2cbe36074b3d907f8c4
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/straight/default.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/straight/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/straight/default.nix
index 8161a1e68626..8d6e76fb24d5 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/straight/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/straight/default.nix
@@ -8,13 +8,13 @@
 
 melpaBuild {
   pname = "straight";
-  version = "0-unstable-2025-01-30";
+  version = "0-unstable-2025-11-21";
 
   src = fetchFromGitHub {
     owner = "radian-software";
     repo = "straight.el";
-    rev = "44a866f28f3ded6bcd8bc79ddc73b8b5044de835";
-    hash = "sha256-riKagjhCn5NyTerw1WqGOn37TZNfmhPb7DS49TXw1CA=";
+    rev = "4b6289f42a4da0c1bae694ba918b43c72daf0330";
+    hash = "sha256-FlGo+Nl6n+xSwQSIrMHJa7tu+MjLG2Ldxf7poJCz4Nc=";
   };
 
   nativeBuildInputs = [ git ];
