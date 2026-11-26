From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paper-age: 1.5.0 -> 1.6.1
Date: Thu, 26 Nov 2026 01:09:32 +0000
Message-ID: <593375.patch.03c9b5685493@nixpkgs.nixlore.dev>
In-Reply-To: <593375@nixpkgs.nixlore.dev>
References: <593375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593375/commits/03c9b5685493fe41eff8d20c7d46436c3e52433c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paper-age/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paper-age/package.nix b/pkgs/by-name/pa/paper-age/package.nix
index 525b3e9c957d..80a834ccf3df 100644
--- a/pkgs/by-name/pa/paper-age/package.nix
+++ b/pkgs/by-name/pa/paper-age/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "paper-age";
-  version = "1.5.0";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "matiaskorhonen";
     repo = "paper-age";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Du5GYk2iWMuUGQ1F6pubDNyMngXpO2ZSk/KpZvHqpcI=";
+    hash = "sha256-BVHVM49YUIdkSmYkQmG7MrRQykC9Y6JtAEtylld4pro=";
   };
 
-  cargoHash = "sha256-Ba0Hp3g3aKr7f6RidxFcES2DExuq/jHH5Gg3bcIoH8k=";
+  cargoHash = "sha256-iM8jsQgfSG0Od1GycrX+TzJZ88SfW1nMMaY+LKaeBTY=";
 
   meta = {
     description = "Easy and secure paper backups of secrets";
