From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] lib.licenses: add fsfullr
Date: Tue, 04 Aug 2026 10:22:58 +0000
Message-ID: <549090.patch.60f68871d701@nixpkgs.nixlore.dev>
In-Reply-To: <549090@nixpkgs.nixlore.dev>
References: <549090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549090/commits/60f68871d7015caa9d5d9fe57768866822f38dfc
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 3b122a8a56cb..943f083f18ed 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -940,6 +940,11 @@ lib.mapAttrs mkLicense (
       fullName = "FSF All Permissive License";
     };
 
+    fsfullr = {
+      spdxId = "FSFULLR";
+      fullName = "FSF Unlimited License (with License Retention)";
+    };
+
     hl3 = {
       fullName = "Hippocratic License v3.0";
       url = "https://firstdonoharm.dev/version/3/0/core.txt";
