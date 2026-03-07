From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] re-flex: 6.0.0 -> 6.3.0
Date: Sat, 07 Mar 2026 02:20:28 +0000
Message-ID: <497422.patch.001f1ed1303a@nixpkgs.nixlore.dev>
In-Reply-To: <497422@nixpkgs.nixlore.dev>
References: <497422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497422/commits/001f1ed1303a296d3b418de61c85a2b7bf5e8039
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/re-flex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/re-flex/package.nix b/pkgs/by-name/re/re-flex/package.nix
index 8df40cb74b4f..4461637611d4 100644
--- a/pkgs/by-name/re/re-flex/package.nix
+++ b/pkgs/by-name/re/re-flex/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "re-flex";
-  version = "6.0.0";
+  version = "6.3.0";
 
   src = fetchFromGitHub {
     owner = "Genivia";
     repo = "RE-flex";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-p04o2e7Dxx7N6ByCwERz4hKz+vfTIuuZ//AoWSC1qao=";
+    hash = "sha256-+wQyNmHfWQxO58q0M7hrW2xp8i6xrwb8oHAjfZLiI28=";
   };
 
   outputs = [
