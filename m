From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lib.licenses: add stalwart
Date: Tue, 06 Oct 2026 14:19:57 +0000
Message-ID: <570900.patch.4a4f0e6e5ae4@nixpkgs.nixlore.dev>
In-Reply-To: <570900@nixpkgs.nixlore.dev>
References: <570900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570900/commits/4a4f0e6e5ae417e130fb379a698bd5d17ea85d21
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 11e868c94464..e9206d1fe395 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1443,6 +1443,12 @@ lib.mapAttrs mkLicense (
       redistributable = true; # Definitely redistributable though, it's an AGPL derivative
     };
 
+    stalwart = {
+      fullName = "Stalwart Enterprise License 2.0 (SELv2) Agreement";
+      url = "https://github.com/stalwartlabs/cli/blob/main/LICENSES/LicenseRef-SEL.txt";
+      free = false;
+    };
+
     stk = {
       spdxId = "MIT-STK";
       fullName = "MIT-STK License";
