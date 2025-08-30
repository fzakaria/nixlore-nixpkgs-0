From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lib.licenses: drop gpl2Oss
Date: Sat, 30 Aug 2025 13:10:55 +0000
Message-ID: <438617.patch.7efb7bee708c@nixpkgs.nixlore.dev>
In-Reply-To: <438617@nixpkgs.nixlore.dev>
References: <438617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438617/commits/7efb7bee708c4f1a1e90bd3160d1c2487457602a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is not used anywhere in nixpkgs and is not in spdx
---
 lib/licenses.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index deb8dadfedfc..d5cab5fbcbf4 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -650,11 +650,6 @@ lib.mapAttrs mkLicense (
       fullName = "GNU General Public License v2.0 only";
     };
 
-    gpl2Oss = {
-      fullName = "GNU General Public License version 2 only (with OSI approved licenses linking exception)";
-      url = "https://www.mysql.com/about/legal/licensing/foss-exception";
-    };
-
     gpl2Plus = {
       spdxId = "GPL-2.0-or-later";
       fullName = "GNU General Public License v2.0 or later";
