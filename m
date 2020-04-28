From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/znc: set meta.maintainers
Date: Tue, 28 Apr 2020 16:37:57 +0000
Message-ID: <86226.patch.3da32eab47c5@nixpkgs.nixlore.dev>
In-Reply-To: <86226@nixpkgs.nixlore.dev>
References: <86226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86226/commits/3da32eab47c5936fea400ff5fba5beb371b6b04c
X-GitHub-Login: sorki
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
 
