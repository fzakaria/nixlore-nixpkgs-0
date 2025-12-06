From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.passfail2: 0.3.0-unstable-2024-10-17 -> 0.3.0
Date: Sat, 06 Dec 2025 12:21:55 +0000
Message-ID: <468395.patch.52ab51a42e60@nixpkgs.nixlore.dev>
In-Reply-To: <468395@nixpkgs.nixlore.dev>
References: <468395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468395/commits/52ab51a42e6041c4b289abaaff72de6e1ab9e029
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
