From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asak: 0.4.0 -> 0.5.1
Date: Fri, 11 Dec 2026 09:11:51 +0000
Message-ID: <600692.patch.a6bc6f85dcb1@nixpkgs.nixlore.dev>
In-Reply-To: <600692@nixpkgs.nixlore.dev>
References: <600692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600692/commits/a6bc6f85dcb11083b6934418f7df848290a8eb14
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/chaosprint/asak/compare/v0.4.0...v0.5.1

Changelog: https://github.com/chaosprint/asak/releases/tag/v0.5.1
---
 pkgs/by-name/as/asak/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asak/package.nix b/pkgs/by-name/as/asak/package.nix
index f6953827e14a..1f707ebec0a7 100644
--- a/pkgs/by-name/as/asak/package.nix
+++ b/pkgs/by-name/as/asak/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "asak";
-  version = "0.4.0";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "chaosprint";
     repo = "asak";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MLc4OYsArdOWmoAqh2XTi3yQjI1uE7VwvTQ5D0Z1rfI=";
+    hash = "sha256-YPAoo/GmMlrdmO52TjNk1yamh8T4VcEDaLXDmm3leuw=";
   };
 
-  cargoHash = "sha256-sWyMJLyRFYPjnnaKWidVRwgNFlJbhcTBkciwF53e758=";
+  cargoHash = "sha256-BKP/hfPZhtYyfLTnWs7T3vdKANz61h9lyP3pNXAvUho=";
 
   nativeBuildInputs = [
     pkg-config
