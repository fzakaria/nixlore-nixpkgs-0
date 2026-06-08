From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] redshift: adopt by acidbong
Date: Mon, 08 Jun 2026 16:23:08 +0000
Message-ID: <529592.patch.8659931ac074@nixpkgs.nixlore.dev>
In-Reply-To: <529592@nixpkgs.nixlore.dev>
References: <529592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529592/commits/8659931ac0743de6eeac91df0ef1a27ab0f36298
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/redshift/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
index ef12052d6c91..4071fc01b652 100644
--- a/pkgs/applications/misc/redshift/default.nix
+++ b/pkgs/applications/misc/redshift/default.nix
@@ -177,7 +177,7 @@ rec {
       longDescription = "Gammastep" + lib.removePrefix "Redshift" redshift.meta.longDescription;
       homepage = "https://gitlab.com/chinstrap/gammastep";
       mainProgram = "gammastep";
-      maintainers = [ ] ++ redshift.meta.maintainers;
+      maintainers = with lib.maintainers; [ acidbong ] ++ redshift.meta.maintainers;
     };
   };
 }
