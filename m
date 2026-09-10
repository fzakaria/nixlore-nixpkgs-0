From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.specialized-turbo: 0.8.2 -> 0.8.3
Date: Thu, 10 Sep 2026 03:38:39 +0000
Message-ID: <561799.patch.d67b25b79866@nixpkgs.nixlore.dev>
In-Reply-To: <561799@nixpkgs.nixlore.dev>
References: <561799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561799/commits/d67b25b798661e050c3eae0b2a9f70e551d240c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/specialized-turbo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/specialized-turbo/default.nix b/pkgs/development/python-modules/specialized-turbo/default.nix
index 0eb7f75cae11..02751945a57e 100644
--- a/pkgs/development/python-modules/specialized-turbo/default.nix
+++ b/pkgs/development/python-modules/specialized-turbo/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "specialized-turbo";
-  version = "0.8.2";
+  version = "0.8.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JamieMagee";
     repo = "specialized-turbo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ey9XQocBDJDNenCnJ2iz4jcJ5cB+BiTt0ngvOX6PKik=";
+    hash = "sha256-y2T44Az+nDHntwkulPQGYChpG72HoLqWdz6Dr3gJYpE=";
   };
 
   build-system = [ hatchling ];
