From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tweeny: 3.2.0 -> 3.2.1
Date: Sun, 05 Oct 2025 19:01:52 +0000
Message-ID: <448932.patch.2b7df7b2f3c3@nixpkgs.nixlore.dev>
In-Reply-To: <448932@nixpkgs.nixlore.dev>
References: <448932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448932/commits/2b7df7b2f3c310282da2501e31efc4a8c1bccb9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/tweeny/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tw/tweeny/package.nix b/pkgs/by-name/tw/tweeny/package.nix
index e17e0cafe28a..0ab9a342374a 100644
--- a/pkgs/by-name/tw/tweeny/package.nix
+++ b/pkgs/by-name/tw/tweeny/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tweeny";
-  version = "3.2.0";
+  version = "3.2.1";
 
   src = fetchFromGitHub {
     owner = "mobius3";
     repo = "tweeny";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-VmvOMK+FjYZXKH9kPUT2L7pmJMPSr5eXptCcoGWK+qo=";
+    sha256 = "sha256-9nFEI4gignIJaBFW9GDuSJJqeWli6YcKs/uYEL89VsE=";
   };
 
   nativeBuildInputs = [
