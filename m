From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.reviewer-refocus-card: 0.3.0-unstable-2022-12-24 -> 0.1.0-temp-unstable-2022-12-24
Date: Tue, 26 May 2026 06:06:46 +0000
Message-ID: <524326.patch.65c8e1f9e69c@nixpkgs.nixlore.dev>
In-Reply-To: <524326@nixpkgs.nixlore.dev>
References: <524326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524326/commits/65c8e1f9e69c8b256e13f8bd18886c0f69734931
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/addons/reviewer-refocus-card/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/anki/addons/reviewer-refocus-card/default.nix b/pkgs/by-name/an/anki/addons/reviewer-refocus-card/default.nix
index 75946b0eb7ec..01ec1a4e53e7 100644
--- a/pkgs/by-name/an/anki/addons/reviewer-refocus-card/default.nix
+++ b/pkgs/by-name/an/anki/addons/reviewer-refocus-card/default.nix
@@ -6,7 +6,7 @@
 }:
 anki-utils.buildAnkiAddon (finalAttrs: {
   pname = "reviewer-refocus-card";
-  version = "0.3.0-unstable-2022-12-24";
+  version = "0.1.0-temp-unstable-2022-12-24";
   src = fetchFromGitHub {
     owner = "glutanimate";
     repo = "anki-addons-misc";
