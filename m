From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses: add lgpl3LinkingException
Date: Tue, 08 Dec 2026 15:31:38 +0000
Message-ID: <599383.patch.fdaded95f4f1@nixpkgs.nixlore.dev>
In-Reply-To: <599383@nixpkgs.nixlore.dev>
References: <599383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599383/commits/fdaded95f4f114d76ddd0eaff4317d6b45dd0fc9
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index cdff2fdecdeb..b08e2a08d798 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -990,6 +990,11 @@ lib.mapAttrs mkLicense (
       fullName = "GNU Lesser General Public License v2.1 or later";
     };
 
+    lgpl3LinkingException = {
+      spdxId = "LGPL-3.0-linking-exception";
+      fullName = "LGPL-3.0 Linking Exception";
+    };
+
     lgpl3Only = {
       spdxId = "LGPL-3.0-only";
       fullName = "GNU Lesser General Public License v3.0 only";
