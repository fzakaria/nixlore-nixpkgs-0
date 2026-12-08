From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses: add lgpl3LinkingException
Date: Tue, 08 Dec 2026 16:13:43 +0000
Message-ID: <599467.patch.83ad00cb408b@nixpkgs.nixlore.dev>
In-Reply-To: <599467@nixpkgs.nixlore.dev>
References: <599467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599467/commits/83ad00cb408bd096b760bc98bce75e2829591ad0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fdaded95f4f114d76ddd0eaff4317d6b45dd0fc9)
---
 lib/licenses/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 8543f1c32907..78dd8c457541 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -960,6 +960,11 @@ lib.mapAttrs mkLicense (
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
