From: "sweenu" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixosTests.n8n: add maintainers
Date: Fri, 30 Jan 2026 10:32:49 +0000
Message-ID: <485285.patch.f6e9bd071afb@nixpkgs.nixlore.dev>
In-Reply-To: <485285@nixpkgs.nixlore.dev>
References: <485285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285/commits/f6e9bd071afbb70618d097aa0e1a05e2d50a39f0
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/n8n.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/n8n.nix b/nixos/tests/n8n.nix
index d3226e2ed0f4..5f2dcc0c3268 100644
--- a/nixos/tests/n8n.nix
+++ b/nixos/tests/n8n.nix
@@ -6,7 +6,11 @@ let
 in
 {
   name = "n8n";
-  meta.maintainers = with lib.maintainers; [ k900 ];
+  meta.maintainers = with lib.maintainers; [
+    k900
+    sweenu
+    gepbird
+  ];
 
   node.pkgsReadOnly = false;
 
