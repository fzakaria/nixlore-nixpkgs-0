From: "Sokhibjon Orzikulov" <sakhib@orzklv.uz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] e-imzo: change module maintainers to team
Date: Thu, 14 Aug 2025 15:05:13 +0000
Message-ID: <433705.patch.f20a6e88bed4@nixpkgs.nixlore.dev>
In-Reply-To: <433705@nixpkgs.nixlore.dev>
References: <433705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433705/commits/f20a6e88bed4d0c963d1fed051843606bd660dd5
X-GitHub-Login: orzklv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/e-imzo.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/e-imzo.nix b/nixos/modules/services/security/e-imzo.nix
index 1423f3ec9596..d710cc9ac012 100644
--- a/nixos/modules/services/security/e-imzo.nix
+++ b/nixos/modules/services/security/e-imzo.nix
@@ -46,5 +46,5 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ orzklv ];
+  meta.maintainers = lib.teams.uzinfocom.members;
 }
