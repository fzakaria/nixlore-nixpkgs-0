From: "Carl Andersson" <git@lillecarl.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dinit: add lillecarl as maintainer
Date: Wed, 15 Oct 2025 16:16:03 +0000
Message-ID: <452304.patch.59ee335fe584@nixpkgs.nixlore.dev>
In-Reply-To: <452304@nixpkgs.nixlore.dev>
References: <452304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452304/commits/59ee335fe584728361d1b93bc32aac9cf242e737
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dinit/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/dinit/package.nix b/pkgs/by-name/di/dinit/package.nix
index 93ef3172bc74..7487959fbdf9 100644
--- a/pkgs/by-name/di/dinit/package.nix
+++ b/pkgs/by-name/di/dinit/package.nix
@@ -49,7 +49,10 @@ stdenv.mkDerivation rec {
     description = "Service manager / supervision system, which can (on Linux) also function as a system manager and init";
     homepage = "https://davmac.org/projects/dinit";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ aanderse ];
+    maintainers = with lib.maintainers; [
+      aanderse
+      lillecarl
+    ];
     platforms = lib.platforms.unix;
   };
 }
