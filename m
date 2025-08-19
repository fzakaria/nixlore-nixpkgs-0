From: "Benedikt Rips" <benedikt.rips@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tzupdate: add maintainer bmrips
Date: Tue, 19 Aug 2025 20:15:48 +0000
Message-ID: <435089.patch.c7623642c7df@nixpkgs.nixlore.dev>
In-Reply-To: <435089@nixpkgs.nixlore.dev>
References: <435089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435089/commits/c7623642c7df916d512cb8f230ce6efe681962e0
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/tzupdate.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/tzupdate.nix b/nixos/modules/services/misc/tzupdate.nix
index 044b1dc44777..2ef79bdbfabc 100644
--- a/nixos/modules/services/misc/tzupdate.nix
+++ b/nixos/modules/services/misc/tzupdate.nix
@@ -77,5 +77,8 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ doronbehar ];
+  meta.maintainers = with lib.maintainers; [
+    bmrips
+    doronbehar
+  ];
 }
