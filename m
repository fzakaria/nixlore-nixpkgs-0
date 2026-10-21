From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] spike: add maintainer evanwporter
Date: Wed, 21 Oct 2026 02:20:23 +0000
Message-ID: <576649.patch.42461de08099@nixpkgs.nixlore.dev>
In-Reply-To: <576649@nixpkgs.nixlore.dev>
References: <576649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576649/commits/42461de08099a25dafff3a85dba990751ec5b8e4
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spike/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spike/package.nix b/pkgs/by-name/sp/spike/package.nix
index 40fe19ceb572..7f361a9f0a0c 100644
--- a/pkgs/by-name/sp/spike/package.nix
+++ b/pkgs/by-name/sp/spike/package.nix
@@ -53,6 +53,9 @@ stdenv.mkDerivation {
       "x86_64-linux"
       "aarch64-linux"
     ];
-    maintainers = with lib.maintainers; [ blitz ];
+    maintainers = with lib.maintainers; [
+      blitz
+      evanwporter
+    ];
   };
 }
