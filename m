From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signify: 32 -> 33
Date: Fri, 09 Oct 2026 08:26:21 +0000
Message-ID: <572050.patch.073df8e99a63@nixpkgs.nixlore.dev>
In-Reply-To: <572050@nixpkgs.nixlore.dev>
References: <572050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572050/commits/073df8e99a63a5486041f94abd510130f7bc5ff3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signify/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/signify/package.nix b/pkgs/by-name/si/signify/package.nix
index d7c290685fba..5cbf9cb13b69 100644
--- a/pkgs/by-name/si/signify/package.nix
+++ b/pkgs/by-name/si/signify/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "signify";
-  version = "32";
+  version = "33";
 
   src = fetchFromGitHub {
     owner = "aperezdc";
     repo = "signify";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-y2A+Szt451CmaWOc2Y2vBSwSgziJsSnTjNClbdyxG2U=";
+    sha256 = "sha256-cBeCnhLwhRnIVa/naNl5AysSg5RncnOtQpmTHNicHAo=";
   };
 
   doCheck = true;
