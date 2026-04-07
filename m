From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wesnoth: 1.18.6 -> 1.18.7
Date: Tue, 07 Apr 2026 04:19:22 +0000
Message-ID: <507476.patch.6177b85c9dd0@nixpkgs.nixlore.dev>
In-Reply-To: <507476@nixpkgs.nixlore.dev>
References: <507476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507476/commits/6177b85c9dd04e5b4ec558defb15d81526965308
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wesnoth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/wesnoth/package.nix b/pkgs/by-name/we/wesnoth/package.nix
index b72687423698..c8204e765424 100644
--- a/pkgs/by-name/we/wesnoth/package.nix
+++ b/pkgs/by-name/we/wesnoth/package.nix
@@ -39,7 +39,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wesnoth${suffix}";
-  version = if enableDevel then "1.19.22" else "1.18.6";
+  version = if enableDevel then "1.19.22" else "1.18.7";
 
   src = fetchFromGitHub {
     owner = "wesnoth";
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
       if enableDevel then
         "sha256-bqISxp20uiaqGwPshwe/xYwTnKC6K/FNYLE618L2IC4="
       else
-        "sha256-y2ceN7rX8j+pNlaajw32ZxwFrUxqAuILADZvum03NhU=";
+        "sha256-fODkyn4tyWL3PUVjXS4d7OW7VnQSL+fPaytvS8iigXg=";
   };
 
   nativeBuildInputs = [
