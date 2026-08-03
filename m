From: "daroche" <him@daroche.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mk-kde-derivation: reference lib.licenses.fsfap
Date: Mon, 03 Aug 2026 16:58:53 +0000
Message-ID: <548876.patch.cd895fa9822f@nixpkgs.nixlore.dev>
In-Reply-To: <548876@nixpkgs.nixlore.dev>
References: <548876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548876/commits/cd895fa9822fe4bdfe1f7651c01cbea098397485
X-GitHub-Login: RealDaroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/lib/mk-kde-derivation.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
index a43a4548a391..1c53a4a45af3 100644
--- a/pkgs/kde/lib/mk-kde-derivation.nix
+++ b/pkgs/kde/lib/mk-kde-derivation.nix
@@ -35,11 +35,6 @@ let
       # https://invent.kde.org/kdevelop/kdevelop/-/blob/master/LICENSES/LicenseRef-MIT-KDevelop-Ideal.txt
       "LicenseRef-MIT-KDevelop-Ideal" = lib.licenses.mit;
 
-      "FSFAP" = {
-        spdxId = "FSFAP";
-        fullName = "FSF All Permissive License";
-      };
-
       "FSFULLR" = {
         spdxId = "FSFULLR";
         fullName = "FSF Unlimited License (with License Retention)";
