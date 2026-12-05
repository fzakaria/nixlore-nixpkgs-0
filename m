From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age-plugin-se: 0.2.1 -> 0.3.0
Date: Sat, 05 Dec 2026 13:34:01 +0000
Message-ID: <597928.patch.52e91f002561@nixpkgs.nixlore.dev>
In-Reply-To: <597928@nixpkgs.nixlore.dev>
References: <597928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597928/commits/52e91f002561a2ff8382a5913c541c4b051dbd17
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b11a6afaec9c46b6185f020f98f47d63cf3a478e)
---
 pkgs/by-name/ag/age-plugin-se/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ag/age-plugin-se/package.nix b/pkgs/by-name/ag/age-plugin-se/package.nix
index cf49bdaeb314..951c102192df 100644
--- a/pkgs/by-name/ag/age-plugin-se/package.nix
+++ b/pkgs/by-name/ag/age-plugin-se/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "age-plugin-se";
-  version = "0.2.1";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "remko";
     repo = "age-plugin-se";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ga9EYfvscXf8VHSptjgnjaeZT+D/69PAr/s53JOHG20=";
+    hash = "sha256-PbIGjf5E23YKT687yLEE+YWtiiN5XoOmad0ZIFsbzxs=";
   };
 
   nativeBuildInputs = [
