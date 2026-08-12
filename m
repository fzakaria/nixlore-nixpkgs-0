From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miriway: 26.06.3 -> 26.08
Date: Wed, 12 Aug 2026 09:19:50 +0000
Message-ID: <551801.patch.dca9cff0db04@nixpkgs.nixlore.dev>
In-Reply-To: <551801@nixpkgs.nixlore.dev>
References: <551801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551801/commits/dca9cff0db04c3c1f617f6af5a56caeba1841316
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miriway/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/miriway/package.nix b/pkgs/by-name/mi/miriway/package.nix
index b04e904db8bf..ee4c2121bc3e 100644
--- a/pkgs/by-name/mi/miriway/package.nix
+++ b/pkgs/by-name/mi/miriway/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "miriway";
-  version = "26.06.3";
+  version = "26.08";
 
   src = fetchFromGitHub {
     owner = "Miriway";
     repo = "Miriway";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-q1CYySy5lB1bMZYdakHintRH2ZAinThm9rk7WkyY39U=";
+    hash = "sha256-2xQO49WU19NlAg+FYPDw3oKjY+GsTIbXNge/dYWxiTk=";
   };
 
   postPatch = ''
