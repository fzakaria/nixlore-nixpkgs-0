From: "Klaus Frank" <2544867+agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] Fix syntax error in aria2.nix
Date: Wed, 03 Sep 2025 00:05:20 +0000
Message-ID: <439746.patch.3bcc2b9008f0@nixpkgs.nixlore.dev>
In-Reply-To: <439746@nixpkgs.nixlore.dev>
References: <439746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439746/commits/3bcc2b9008f03c035ddbf4a4afcfa7167a416a3b
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/aria2.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
index cd450067764c..ebf030873d7d 100644
--- a/nixos/modules/services/networking/aria2.nix
+++ b/nixos/modules/services/networking/aria2.nix
@@ -239,7 +239,7 @@ in
         UMask = cfg.serviceUMask;
       };
     };
-  })];
+  }); ];
 
   meta.maintainers = [ lib.maintainers.timhae ];
 }
