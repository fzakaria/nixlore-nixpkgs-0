From: "Peter Retzlaff" <pe.retzlaff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hey-mail: remove peret as maintainer
Date: Sat, 28 Nov 2026 17:08:49 +0000
Message-ID: <594640.patch.602feb84f4a3@nixpkgs.nixlore.dev>
In-Reply-To: <594640@nixpkgs.nixlore.dev>
References: <594640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594640/commits/602feb84f4a34d039d58bdce0a5f419c741d0056
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit be6894dfe009a817457365827eb3a44f4fe1c421)
---
 pkgs/by-name/he/hey-mail/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/hey-mail/package.nix b/pkgs/by-name/he/hey-mail/package.nix
index db13c4d9a51a..50145d7c21ce 100644
--- a/pkgs/by-name/he/hey-mail/package.nix
+++ b/pkgs/by-name/he/hey-mail/package.nix
@@ -175,7 +175,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Desktop client for HEY email";
     license = lib.licenses.unfree;
     mainProgram = "hey-mail";
-    maintainers = [ lib.maintainers.peret ];
+    maintainers = [ ];
     platforms = [ "x86_64-linux" ];
   };
 })
