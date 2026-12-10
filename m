From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] nixos/znc: set meta.maintainers
Date: Thu, 10 Dec 2026 17:36:42 +0000
Message-ID: <600436.patch.8605a4aa130c@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/8605a4aa130c75d260013b3aef3924100f506c7c
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/znc/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/znc/default.nix b/nixos/modules/services/networking/znc/default.nix
index fa937051d43e..327b5ac298a8 100644
--- a/nixos/modules/services/networking/znc/default.nix
+++ b/nixos/modules/services/networking/znc/default.nix
@@ -108,6 +108,10 @@ let
 in
 
 {
+  meta.maintainers = with maintainers; [
+    infinisil
+    sorki
+  ];
 
   imports = [ ./options.nix ];
 
