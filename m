From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dtach: add yiyu as maintainer
Date: Tue, 06 Jan 2026 05:25:26 +0000
Message-ID: <477356.patch.8ef9b256c19b@nixpkgs.nixlore.dev>
In-Reply-To: <477356@nixpkgs.nixlore.dev>
References: <477356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477356/commits/8ef9b256c19be57222d12d71afd8733befdbd0e9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dtach/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dt/dtach/package.nix b/pkgs/by-name/dt/dtach/package.nix
index f5489619e645..3dfa1db538c9 100644
--- a/pkgs/by-name/dt/dtach/package.nix
+++ b/pkgs/by-name/dt/dtach/package.nix
@@ -47,7 +47,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.jmbaur ];
+    maintainers = with lib.maintainers; [
+      jmbaur
+      yiyu
+    ];
     mainProgram = "dtach";
   };
 })
