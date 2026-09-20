From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.specialized-turbo: 0.8.3 -> 0.8.4
Date: Sun, 20 Sep 2026 11:27:20 +0000
Message-ID: <565214.patch.3588623186e3@nixpkgs.nixlore.dev>
In-Reply-To: <565214@nixpkgs.nixlore.dev>
References: <565214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565214/commits/3588623186e3207d74ef2519b496bc91932a7b7a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/specialized-turbo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/specialized-turbo/default.nix b/pkgs/development/python-modules/specialized-turbo/default.nix
index 02751945a57e..0c9381497f38 100644
--- a/pkgs/development/python-modules/specialized-turbo/default.nix
+++ b/pkgs/development/python-modules/specialized-turbo/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "specialized-turbo";
-  version = "0.8.3";
+  version = "0.8.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JamieMagee";
     repo = "specialized-turbo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-y2T44Az+nDHntwkulPQGYChpG72HoLqWdz6Dr3gJYpE=";
+    hash = "sha256-kyYjIF1TaIV8PtRWhQlXYLO2AzI/utT0ZE7NCXDhhj0=";
   };
 
   build-system = [ hatchling ];
