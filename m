From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] python3Packages.yark: fix changelog
Date: Sun, 10 May 2026 22:55:31 +0000
Message-ID: <518874.patch.d0253d2d8fc6@nixpkgs.nixlore.dev>
In-Reply-To: <518874@nixpkgs.nixlore.dev>
References: <518874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518874/commits/d0253d2d8fc648876bbe663a5b6e75dcec1d0377
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yark/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/yark/default.nix b/pkgs/development/python-modules/yark/default.nix
index 7c1cc3ee7138..444a6a521ac8 100644
--- a/pkgs/development/python-modules/yark/default.nix
+++ b/pkgs/development/python-modules/yark/default.nix
@@ -49,7 +49,7 @@ buildPythonPackage rec {
     description = "Module for YouTube archiving";
     mainProgram = "yark";
     homepage = "https://github.com/Owez/yark";
-    changelog = "https://github.com/Owez/yark/releases/tag/v${version}";
+    changelog = "https://github.com/Owez/yark/releases/tag/v${lib.versions.majorMinor version}";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
