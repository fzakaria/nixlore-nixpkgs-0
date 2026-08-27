From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] restate: 1.7.3 -> 1.7.7
Date: Thu, 27 Aug 2026 02:04:17 +0000
Message-ID: <556888.patch.0388ac4cfdc0@nixpkgs.nixlore.dev>
In-Reply-To: <556888@nixpkgs.nixlore.dev>
References: <556888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556888/commits/0388ac4cfdc0a36e1dc49308143917276a2de584
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
index 4581a5ee7837..f2ebd7b00c52 100644
--- a/pkgs/by-name/re/restate/package.nix
+++ b/pkgs/by-name/re/restate/package.nix
@@ -26,16 +26,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "restate";
-  version = "1.7.3";
+  version = "1.7.7";
 
   src = fetchFromGitHub {
     owner = "restatedev";
     repo = "restate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b3IjQDTl8ci5gimlGLkynNbihIbOzh58GqYPFqJGJF0=";
+    hash = "sha256-uM1/ZwAyneU0KmCcJS5ogSgMUmnrMeLAI8iPcNQMfSg=";
   };
 
-  cargoHash = "sha256-ElTTl2erDT3+b21lKfkPRyFrn3cvL0+VziEMLELwNaU=";
+  cargoHash = "sha256-c0qNFoyQCY2EWIPf/Ge6OTsQKyA5/52ahwdxyduJFCQ=";
 
   env = {
     PROTOC = lib.getExe protobuf;
