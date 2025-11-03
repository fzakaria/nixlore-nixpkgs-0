From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses: add mit-enna
Date: Mon, 03 Nov 2025 20:47:15 +0000
Message-ID: <458238.patch.4a540db6aa65@nixpkgs.nixlore.dev>
In-Reply-To: <458238@nixpkgs.nixlore.dev>
References: <458238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458238/commits/4a540db6aa6535fc75933f9a04f8b2bd56804dc0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index b3d4a82b87c8..dfdfbef9c16c 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -988,6 +988,11 @@ lib.mapAttrs mkLicense (
       fullName = "CMU License";
     };
 
+    mit-enna = {
+      spdxId = "MIT-enna";
+      fullName = "enna License";
+    };
+
     mit-feh = {
       spdxId = "MIT-feh";
       fullName = "feh License";
