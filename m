From: "jel" <25802745+jelni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lucida-downloader: 0.7.0 -> 0.8.0
Date: Sun, 19 Apr 2026 23:06:39 +0000
Message-ID: <511589.patch.f1a131a53c02@nixpkgs.nixlore.dev>
In-Reply-To: <511589@nixpkgs.nixlore.dev>
References: <511589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511589/commits/f1a131a53c0214e3f47ece6ccb9877b0e807f96e
X-GitHub-Login: jelni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lucida-downloader/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lu/lucida-downloader/package.nix b/pkgs/by-name/lu/lucida-downloader/package.nix
index a109c88b458e..d14bfe592209 100644
--- a/pkgs/by-name/lu/lucida-downloader/package.nix
+++ b/pkgs/by-name/lu/lucida-downloader/package.nix
@@ -7,25 +7,26 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lucida-downloader";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "jelni";
     repo = "lucida-downloader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f5cegAucJSiRekTAZBkrdn0HoEELvINN6Rd5Ehb7InA=";
+    hash = "sha256-284f3+yKkE37wZzmyW7qupvYwEkmLvco8lc5dFSiLAQ=";
   };
 
   passthru.updateScript = nix-update-script { };
 
-  cargoHash = "sha256-ADo0AuMsvd86ytlVStBXPJ9vFG/JeSm2kDMGM5VCqzA=";
+  cargoHash = "sha256-PT8E9AqvhChKk76AA2qsAf2ICy5maQ9SK96V/vkmwy8=";
 
   meta = {
     description = "Multithreaded client for downloading music for free with lucida";
     homepage = "https://github.com/jelni/lucida-downloader";
-    license = lib.licenses.gpl3Plus;
+    license = lib.licenses.agpl3Plus;
     mainProgram = "lucida";
     maintainers = with lib.maintainers; [
+      jelni
       surfaceflinger
     ];
   };
