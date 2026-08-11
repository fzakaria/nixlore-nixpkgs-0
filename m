From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scalafmt: add agilesteel as maintainer
Date: Tue, 11 Aug 2026 22:40:06 +0000
Message-ID: <551654.patch.1ad42c2b6275@nixpkgs.nixlore.dev>
In-Reply-To: <551654@nixpkgs.nixlore.dev>
References: <551654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551654/commits/1ad42c2b62752bf998c3102046749edebb6fb358
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scalafmt/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scalafmt/package.nix b/pkgs/by-name/sc/scalafmt/package.nix
index 9ad05037acec..66cdf332ca46 100644
--- a/pkgs/by-name/sc/scalafmt/package.nix
+++ b/pkgs/by-name/sc/scalafmt/package.nix
@@ -53,7 +53,10 @@ stdenv.mkDerivation {
     description = "Opinionated code formatter for Scala";
     homepage = "http://scalameta.org/scalafmt";
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.markus1189 ];
+    maintainers = with lib.maintainers; [
+      agilesteel
+      markus1189
+    ];
     mainProgram = "scalafmt";
   };
 }
