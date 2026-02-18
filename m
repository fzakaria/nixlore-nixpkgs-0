From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.stanza: add Stebalien as a co-maintainer
Date: Wed, 18 Feb 2026 04:11:27 +0000
Message-ID: <491614.patch.8b22469fef9a@nixpkgs.nixlore.dev>
In-Reply-To: <491614@nixpkgs.nixlore.dev>
References: <491614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491614/commits/8b22469fef9ad413fcabb0edcaf06be4a5592c12
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stanza/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/stanza/default.nix b/pkgs/development/python-modules/stanza/default.nix
index 37b375d3ae46..ecdcb30b062f 100644
--- a/pkgs/development/python-modules/stanza/default.nix
+++ b/pkgs/development/python-modules/stanza/default.nix
@@ -56,6 +56,9 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/stanfordnlp/stanza/";
     changelog = "https://github.com/stanfordnlp/stanza/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ riotbib ];
+    maintainers = with lib.maintainers; [
+      riotbib
+      Stebalien
+    ];
   };
 })
