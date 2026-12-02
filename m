From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.hid-fanatecff: 0.2.3 -> 0.3.0
Date: Wed, 02 Dec 2026 22:44:32 +0000
Message-ID: <596839.patch.62dbf3286d60@nixpkgs.nixlore.dev>
In-Reply-To: <596839@nixpkgs.nixlore.dev>
References: <596839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596839/commits/62dbf3286d602d26cf687348756f7afba4e183b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/hid-fanatecff/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/hid-fanatecff/default.nix b/pkgs/os-specific/linux/hid-fanatecff/default.nix
index d368e6954102..eaac49e70b4d 100644
--- a/pkgs/os-specific/linux/hid-fanatecff/default.nix
+++ b/pkgs/os-specific/linux/hid-fanatecff/default.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hid-fanatecff";
-  version = "0.2.3";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "gotzl";
     repo = "hid-fanatecff";
     tag = finalAttrs.version;
-    hash = "sha256-lJ+Pn1OLgZK+T1dsV1mwzAwJJgsouFFwDH7bFUD1SGI=";
+    hash = "sha256-J8ZCwP8L+Vfpi8UMGhu/pNHmPRbJUxbBUGhHIC3Aw5E=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
