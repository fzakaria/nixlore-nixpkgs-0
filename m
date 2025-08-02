From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] crispy-doom: add myself as maintainer
Date: Sat, 02 Aug 2025 11:15:40 +0000
Message-ID: <430346.patch.8cdc932fb9f1@nixpkgs.nixlore.dev>
In-Reply-To: <430346@nixpkgs.nixlore.dev>
References: <430346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430346/commits/8cdc932fb9f1511e92276c3f652cc57e75415c45
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crispy-doom/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/crispy-doom/package.nix b/pkgs/by-name/cr/crispy-doom/package.nix
index dade280730bd..a4993ef6c200 100644
--- a/pkgs/by-name/cr/crispy-doom/package.nix
+++ b/pkgs/by-name/cr/crispy-doom/package.nix
@@ -62,6 +62,9 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "crispy-doom";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ neonfuz ];
+    maintainers = with lib.maintainers; [
+      Gliczy
+      neonfuz
+    ];
   };
 })
