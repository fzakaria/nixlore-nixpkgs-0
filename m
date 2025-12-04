From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.anki-quizlet-importer-extended: 2025.03.13 -> 2025.09.28
Date: Thu, 04 Dec 2025 16:54:13 +0000
Message-ID: <467874.patch.929a03a9ad37@nixpkgs.nixlore.dev>
In-Reply-To: <467874@nixpkgs.nixlore.dev>
References: <467874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467874/commits/929a03a9ad37148f9b500fcdcad85db420fc784b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../an/anki/addons/anki-quizlet-importer-extended/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/anki/addons/anki-quizlet-importer-extended/default.nix b/pkgs/by-name/an/anki/addons/anki-quizlet-importer-extended/default.nix
index 2c552d249beb..a6cd86a9178c 100644
--- a/pkgs/by-name/an/anki/addons/anki-quizlet-importer-extended/default.nix
+++ b/pkgs/by-name/an/anki/addons/anki-quizlet-importer-extended/default.nix
@@ -6,12 +6,12 @@
 }:
 anki-utils.buildAnkiAddon (finalAttrs: {
   pname = "anki-quizlet-importer-extended";
-  version = "2025.03.13";
+  version = "2025.09.28";
   src = fetchFromGitHub {
     owner = "sviatoslav-lebediev";
     repo = "anki-quizlet-importer-extended";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-46j/CXhsrehu00P5QLuOj/08gNlFeJttslAFLgz7AJ8=";
+    hash = "sha256-j/ow/HCc70dD/BpMDqGx7rib7G0FfxazzjuPmEQbYTk=";
   };
   passthru.updateScript = nix-update-script { };
   meta = {
