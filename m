From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreutils: add mdaniels5757 as co-maintainer
Date: Wed, 31 Dec 2025 19:24:36 +0000
Message-ID: <475701.patch.a115c65777c7@nixpkgs.nixlore.dev>
In-Reply-To: <475701@nixpkgs.nixlore.dev>
References: <475701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475701/commits/a115c65777c71bfb596d38febb9f9053ff2ca3fe
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/coreutils/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index dd6cfcdb68d0..f06e5471ebe1 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -273,7 +273,10 @@ stdenv.mkDerivation rec {
       are expected to exist on every operating system.
     '';
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ das_j ];
+    maintainers = with lib.maintainers; [
+      das_j
+      mdaniels5757
+    ];
     platforms = with lib.platforms; unix ++ windows;
     priority = 10;
   };
