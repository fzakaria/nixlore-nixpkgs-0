From: "max-amb" <max@max-amb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.licenses: Add cwe-tou as a license
Date: Sun, 30 Aug 2026 11:57:57 +0000
Message-ID: <557991.patch.f37d9c719d08@nixpkgs.nixlore.dev>
In-Reply-To: <557991@nixpkgs.nixlore.dev>
References: <557991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557991/commits/f37d9c719d08271db73f7ed2a0a8c58ab6a31005
X-GitHub-Login: max-amb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is in preparation for packaging cwe2.
---
 lib/licenses/licenses.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 6ddb588312fa..300e35d5bdef 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -555,6 +555,12 @@ lib.mapAttrs mkLicense (
       fullName = "curl License";
     };
 
+    cwe-tou = {
+      url = "https://cwe.mitre.org/about/termsofuse.html";
+      fullName = "CWE Terms of Use";
+      free = false;
+    };
+
     dec3Clause = {
       spdxId = "DEC-3-Clause";
       fullName = "DEC 3-Clause License";
