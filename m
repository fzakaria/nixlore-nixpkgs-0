From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses: add ttyp0
Date: Wed, 18 Nov 2026 22:44:59 +0000
Message-ID: <590135.patch.b7dd30a730e6@nixpkgs.nixlore.dev>
In-Reply-To: <590135@nixpkgs.nixlore.dev>
References: <590135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590135/commits/b7dd30a730e6700d2f009141dc294e55fa8dbb55
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 1d4f27c99aa5..9e72f8e290ef 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1604,6 +1604,11 @@ lib.mapAttrs mkLicense (
       fullName = "Tomorrow Open Source Technology License 1.0";
     };
 
+    ttyp0 = {
+      spdxId = "TTYP0";
+      fullName = "TTYP0 License";
+    };
+
     ubdlException = {
       spdxId = "UBDL-exception";
       fullName = "Unmodified Binary Distribution exception";
