From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses: add owl094
Date: Tue, 06 Oct 2026 14:30:53 +0000
Message-ID: <570908.patch.0dc9dcd432d6@nixpkgs.nixlore.dev>
In-Reply-To: <570908@nixpkgs.nixlore.dev>
References: <570908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570908/commits/0dc9dcd432d6f5fded9f2fee037accd27eda1f31
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 11e868c94464..5415d67ac495 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1307,6 +1307,11 @@ lib.mapAttrs mkLicense (
       fullName = "Open Software License 3.0";
     };
 
+    owl094 = {
+      fullName = "Open Works License v0.9.4";
+      url = "https://owl.apotheon.org/";
+    };
+
     paratype = {
       spdxId = "ParaType-Free-Font-1.3";
       fullName = "ParaType Free Font Licensing Agreement v1.3";
