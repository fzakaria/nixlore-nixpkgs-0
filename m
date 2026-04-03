From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.eightyone: 0-unstable-2024-10-21 -> 0-unstable-2026-03-31
Date: Fri, 03 Apr 2026 23:53:53 +0000
Message-ID: <506443.patch.8d8f825659d3@nixpkgs.nixlore.dev>
In-Reply-To: <506443@nixpkgs.nixlore.dev>
References: <506443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506443/commits/8d8f825659d3507fce7728f93e7e53eaf37085eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/eightyone.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/eightyone.nix b/pkgs/applications/emulators/libretro/cores/eightyone.nix
index 88f0fa5822df..21b32cc816ac 100644
--- a/pkgs/applications/emulators/libretro/cores/eightyone.nix
+++ b/pkgs/applications/emulators/libretro/cores/eightyone.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "81";
-  version = "0-unstable-2024-10-21";
+  version = "0-unstable-2026-03-31";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "81-libretro";
-    rev = "ffc99f27f092addc9ddd34dd0e3a3d4d1c053cbf";
-    hash = "sha256-3AIXk3LJHZHWIojMeo2BJHWYDHQ17WVbkwjFhXM14ZE=";
+    rev = "f9e5fa3bef9a6d6e1e19a4b1c7e5922467b582a2";
+    hash = "sha256-c/0L0NLAFyyjQcPNmmfHW29i1As4Wk2/U3qKtClk1VE=";
   };
 
   meta = {
