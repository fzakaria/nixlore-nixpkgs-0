From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dosage-tracker: 2.1.9 -> 2.1.10
Date: Mon, 07 Dec 2026 03:18:10 +0000
Message-ID: <598572.patch.c14001493acb@nixpkgs.nixlore.dev>
In-Reply-To: <598572@nixpkgs.nixlore.dev>
References: <598572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598572/commits/c14001493acb773b8972cfb369d1fb05ba7d4ed6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dosage-tracker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dosage-tracker/package.nix b/pkgs/by-name/do/dosage-tracker/package.nix
index 67ec1658476a..537d28b647c7 100644
--- a/pkgs/by-name/do/dosage-tracker/package.nix
+++ b/pkgs/by-name/do/dosage-tracker/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dosage";
-  version = "2.1.9";
+  version = "2.1.10";
 
   src = fetchFromGitHub {
     owner = "diegopvlk";
     repo = "Dosage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M6wKG6PGL6YIO71XoX3bW8gu38WZidi8cqieQ0hfU9k=";
+    hash = "sha256-Uy61kG3+E2oTtgFyFXO4iqJRQk9N0HNUcZ3oUk6wLyg=";
   };
 
   # https://github.com/NixOS/nixpkgs/issues/318830
