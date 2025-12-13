From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.passfail2: 0.3.0-unstable-2024-10-17 -> 0.3.0
Date: Sat, 13 Dec 2025 04:56:20 +0000
Message-ID: <470351.patch.48760d4fc705@nixpkgs.nixlore.dev>
In-Reply-To: <470351@nixpkgs.nixlore.dev>
References: <470351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470351/commits/48760d4fc705d1cc07c838c95aabd22bc8281c3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/addons/passfail2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/anki/addons/passfail2/default.nix b/pkgs/by-name/an/anki/addons/passfail2/default.nix
index 73746c1a568a..dd80f3b6d560 100644
--- a/pkgs/by-name/an/anki/addons/passfail2/default.nix
+++ b/pkgs/by-name/an/anki/addons/passfail2/default.nix
@@ -6,7 +6,7 @@
 }:
 anki-utils.buildAnkiAddon (finalAttrs: {
   pname = "passfail2";
-  version = "0.3.0-unstable-2024-10-17";
+  version = "0.3.0";
   src = fetchFromGitHub {
     owner = "lambdadog";
     repo = "passfail2";
