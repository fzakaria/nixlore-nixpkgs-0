From: "Sophie D" <commits@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dotacat: update src url
Date: Fri, 02 Oct 2026 11:56:31 +0000
Message-ID: <569417.patch.da2c5bc5bc8b@nixpkgs.nixlore.dev>
In-Reply-To: <569417@nixpkgs.nixlore.dev>
References: <569417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569417/commits/da2c5bc5bc8b13338cc65b9f3ea90a97962b826b
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotacat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dotacat/package.nix b/pkgs/by-name/do/dotacat/package.nix
index cf7ed7d1f13d..67d994016248 100644
--- a/pkgs/by-name/do/dotacat/package.nix
+++ b/pkgs/by-name/do/dotacat/package.nix
@@ -10,7 +10,7 @@ rustPlatform.buildRustPackage {
 
   src = fetchFromGitLab {
     domain = "gitlab.scd31.com";
-    owner = "stephen";
+    owner = "sophie";
     repo = "dotacat";
     rev = "f3b7e7816bed6b84123e066c57cf4003d77a85f1";
     hash = "sha256-y+u9PO01W+IzBatGHZpgOD7cRKjdeuy4/VX7/V9cu3Q=";
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage {
 
   meta = {
     description = "Like lolcat, but fast";
-    homepage = "https://gitlab.scd31.com/stephen/dotacat";
+    homepage = "https://gitlab.scd31.com/sophie/dotacat";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ traxys ];
     mainProgram = "dotacat";
