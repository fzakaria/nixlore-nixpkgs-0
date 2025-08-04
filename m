From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] audiobookshelf: 2.26.3 -> 2.27.0
Date: Mon, 04 Aug 2025 12:25:12 +0000
Message-ID: <430905.patch.f1580ad90b88@nixpkgs.nixlore.dev>
In-Reply-To: <430905@nixpkgs.nixlore.dev>
References: <430905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430905/commits/f1580ad90b88ceda3102f04cde4503963bcc4287
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/advplyr/audiobookshelf/releases/tag/v2.27.0
---
 pkgs/by-name/au/audiobookshelf/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
index 7ed68a9da184..40f8fc78c837 100644
--- a/pkgs/by-name/au/audiobookshelf/package.nix
+++ b/pkgs/by-name/au/audiobookshelf/package.nix
@@ -15,10 +15,10 @@
 
 let
   source = {
-    version = "2.26.3";
-    hash = "sha256-AnPHwb3ad6TvgQ9DJdOYwQ+RwE5+iMA7tDAPnviQ9YM=";
-    npmDepsHash = "sha256-+UbOYtS0lumYajQklm0izgW6oNb0QcxvDKYtRSFICj8=";
-    clientNpmDepsHash = "sha256-5BHutO2aCvVWvN/LySMtgPPl9HQLsu8Tjj/k7FIiAr8=";
+    version = "2.27.0";
+    hash = "sha256-FKWK/yYMNBrGgfWtdUC9DpQ2y8mBn3/5G+buQNzzot4=";
+    npmDepsHash = "sha256-FpRO7lhgQNZ5wHQwHFIxkrYfmivgTopXKFcrQ48B20w=";
+    clientNpmDepsHash = "sha256-GHN49bo7m9pzvwNvkVtA0cwTv+rWSAKpBHG7jqXm/vo=";
   };
 
   src = fetchFromGitHub {
