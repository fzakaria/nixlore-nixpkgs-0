From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wesnoth: 1.18.7 -> 1.18.8
Date: Tue, 25 Aug 2026 03:56:59 +0000
Message-ID: <556303.patch.b6bbdf095346@nixpkgs.nixlore.dev>
In-Reply-To: <556303@nixpkgs.nixlore.dev>
References: <556303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556303/commits/b6bbdf0953465b248f3e155e7e6787d1bc14ebdd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wesnoth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/wesnoth/package.nix b/pkgs/by-name/we/wesnoth/package.nix
index c1b67c128435..71c8563d9702 100644
--- a/pkgs/by-name/we/wesnoth/package.nix
+++ b/pkgs/by-name/we/wesnoth/package.nix
@@ -38,7 +38,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wesnoth${suffix}";
-  version = if enableDevel then "1.19.24" else "1.18.7";
+  version = if enableDevel then "1.19.24" else "1.18.8";
 
   src = fetchFromGitHub {
     owner = "wesnoth";
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
       if enableDevel then
         "sha256-q6gdzHDPkG/RqpJxIHqWsxD0n8dzKajDhAT49bjmq78="
       else
-        "sha256-fODkyn4tyWL3PUVjXS4d7OW7VnQSL+fPaytvS8iigXg=";
+        "sha256-Tgp3y120j5nqoBrDo7D9C0FcVO3TH5lf+/SoCjR+ikc=";
   };
 
   nativeBuildInputs = [
