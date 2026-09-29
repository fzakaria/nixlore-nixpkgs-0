From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.licenses: drop deprecated `apsl{10,20}`
Date: Tue, 29 Sep 2026 17:14:06 +0000
Message-ID: <568330.patch.10d8e3d8cb29@nixpkgs.nixlore.dev>
In-Reply-To: <568330@nixpkgs.nixlore.dev>
References: <568330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568330/commits/10d8e3d8cb293bb90807cf2eaa760f5930376d97
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 37197cf4e2e6..11e868c94464 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1726,18 +1726,6 @@ lib.mapAttrs mkLicense (
   }
   // {
     # TODO: remove legacy aliases
-    apsl10 = {
-      # deprecated for consistency with `apple-psl20`; use `apple-psl10`
-      spdxId = "APSL-1.0";
-      fullName = "Apple Public Source License 1.0";
-      deprecated = true;
-    };
-    apsl20 = {
-      # deprecated due to confusion with Apache-2.0; use `apple-psl20`
-      spdxId = "APSL-2.0";
-      fullName = "Apple Public Source License 2.0";
-      deprecated = true;
-    };
     gpl2 = {
       spdxId = "GPL-2.0";
       fullName = "GNU General Public License v2.0";
