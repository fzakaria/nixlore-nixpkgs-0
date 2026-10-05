From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/soft-serve: add miniharinn to maintainers
Date: Mon, 05 Oct 2026 20:40:07 +0000
Message-ID: <570619.patch.7f7b0150bda4@nixpkgs.nixlore.dev>
In-Reply-To: <570619@nixpkgs.nixlore.dev>
References: <570619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570619/commits/7f7b0150bda45e45ed2f8447e3df67f006a3a51e
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/soft-serve.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/soft-serve.nix b/nixos/modules/services/misc/soft-serve.nix
index eea9dd7fdf7e..d4e502070cfd 100644
--- a/nixos/modules/services/misc/soft-serve.nix
+++ b/nixos/modules/services/misc/soft-serve.nix
@@ -98,5 +98,8 @@ in
     };
   };
 
-  meta.maintainers = [ lib.maintainers.dadada ];
+  meta.maintainers = with lib.maintainers; [
+    dadada
+    miniharinn
+  ];
 }
