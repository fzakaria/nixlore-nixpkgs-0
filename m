From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wesnoth: 1.18.5 -> 1.18.6, wesnoth-devel: 1.19.18 -> 1.19.19
Date: Tue, 23 Dec 2025 06:43:11 +0000
Message-ID: <473504.patch.dc34f21050a8@nixpkgs.nixlore.dev>
In-Reply-To: <473504@nixpkgs.nixlore.dev>
References: <473504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473504/commits/dc34f21050a81d0a075f8216c97898bd1f2e2f05
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://github.com/wesnoth/wesnoth/blob/1.18.6/changelog.md
- https://github.com/wesnoth/wesnoth/blob/1.19.9/changelog.md
---
 pkgs/by-name/we/wesnoth/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/wesnoth/package.nix b/pkgs/by-name/we/wesnoth/package.nix
index a382d09da84c..6df5bd7519a3 100644
--- a/pkgs/by-name/we/wesnoth/package.nix
+++ b/pkgs/by-name/we/wesnoth/package.nix
@@ -39,7 +39,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wesnoth${suffix}";
-  version = if enableDevel then "1.19.18" else "1.18.5";
+  version = if enableDevel then "1.19.19" else "1.18.6";
 
   src = fetchFromGitHub {
     owner = "wesnoth";
@@ -47,9 +47,9 @@ stdenv.mkDerivation (finalAttrs: {
     tag = finalAttrs.version;
     hash =
       if enableDevel then
-        "sha256-BZPS60MNg9w0nf/P+vwzp2voQ5Sb1imGJIjrpJm12R0="
+        "sha256-9MExXXRnkjEWzOW7TPtNmwExoW7s0/u8w34n7DIS0YU="
       else
-        "sha256-0VZJAmaCg12x4S07H1kl5s2NGMEo/NSVnzMniREmPJk=";
+        "sha256-y2ceN7rX8j+pNlaajw32ZxwFrUxqAuILADZvum03NhU=";
   };
 
   nativeBuildInputs = [
