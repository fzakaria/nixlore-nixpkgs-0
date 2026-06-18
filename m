From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/polkit: adopt by zimward
Date: Thu, 18 Jun 2026 11:58:49 +0000
Message-ID: <532954.patch.d842b18bb999@nixpkgs.nixlore.dev>
In-Reply-To: <532954@nixpkgs.nixlore.dev>
References: <532954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532954/commits/d842b18bb999a3862780df61f97a86a5c6b58dd5
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/polkit.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
index 6ea840d4ccf3..360602d621b2 100644
--- a/nixos/modules/security/polkit.nix
+++ b/nixos/modules/security/polkit.nix
@@ -173,4 +173,7 @@ in
     users.groups.polkituser = { };
   };
 
+  meta = {
+    maintainers = with lib.maintainers; [ zimward ];
+  };
 }
