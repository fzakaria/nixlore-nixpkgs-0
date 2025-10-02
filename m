From: "joyfulcat" <matyias13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] ran nixfmt pkgs/by-name/wa/waterfox/default.nix in nix-shell
Date: Thu, 02 Oct 2025 23:43:32 +0000
Message-ID: <448095.patch.74447c716de1@nixpkgs.nixlore.dev>
In-Reply-To: <448095@nixpkgs.nixlore.dev>
References: <448095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448095/commits/74447c716de12ef1469705e60b916da9a12a659c
X-GitHub-Login: cmdorexe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waterfox/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wa/waterfox/default.nix b/pkgs/by-name/wa/waterfox/default.nix
index d1c8f6d352a3..e4b8988a215f 100644
--- a/pkgs/by-name/wa/waterfox/default.nix
+++ b/pkgs/by-name/wa/waterfox/default.nix
@@ -202,10 +202,8 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.waterfox.net/";
     license = lib.licenses.mpl20;
     platforms = [ "x86_64-linux" ];
-    maintainers =
-      with lib.maintainers;
-      [
-        # your name here
-      ];
+    maintainers = with lib.maintainers; [
+      # your name here
+    ];
   };
 })
