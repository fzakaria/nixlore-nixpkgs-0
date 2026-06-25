From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] licenses: add `Reticulum License`
Date: Thu, 25 Jun 2026 10:01:21 +0000
Message-ID: <535222.patch.ba44c4a4befd@nixpkgs.nixlore.dev>
In-Reply-To: <535222@nixpkgs.nixlore.dev>
References: <535222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535222/commits/ba44c4a4befd37f244ba28c341d4c20678779a49
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 282b41b6f3b4..74180367b95a 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1323,6 +1323,17 @@ lib.mapAttrs mkLicense (
       fullName = "Qwt exception 1.0";
     };
 
+    reticulum = {
+      # The Reticulum License restricts certain fields of use, notably systems
+      # intended to harm human beings and AI/ML training datasets. Such usage
+      # restrictions are incompatible with the Open Source Definition
+      # (https://opensource.org/osd), in particular "No Discrimination Against
+      # Fields of Endeavor".
+      free = false;
+      fullName = "Reticulum License";
+      url = "https://reticulum.network/license";
+    };
+
     ruby = {
       spdxId = "Ruby";
       fullName = "Ruby License";
