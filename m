From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/iwd: add maintainer tmarkus
Date: Sat, 26 Sep 2026 16:06:58 +0000
Message-ID: <567200.patch.542abe0d7158@nixpkgs.nixlore.dev>
In-Reply-To: <567200@nixpkgs.nixlore.dev>
References: <567200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567200/commits/542abe0d7158dbe9d097ea1259aeee09198facaa
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/iwd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
index 83c0e6c24515..faa3af87f431 100644
--- a/nixos/modules/services/networking/iwd.nix
+++ b/nixos/modules/services/networking/iwd.nix
@@ -81,5 +81,5 @@ in
     };
   };
 
-  meta.maintainers = [ ];
+  meta.maintainers = with lib.maintainers; [ tmarkus ];
 }
