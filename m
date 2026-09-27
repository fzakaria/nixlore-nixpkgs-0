From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muso: fix version, enable structuredAttrs
Date: Sun, 27 Sep 2026 00:47:26 +0000
Message-ID: <567300.patch.fcbfd23ce775@nixpkgs.nixlore.dev>
In-Reply-To: <567300@nixpkgs.nixlore.dev>
References: <567300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567300/commits/fcbfd23ce77537b1ae0e6daf08685a1556224245
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muso/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/muso/package.nix b/pkgs/by-name/mu/muso/package.nix
index 727f2725624e..3f2d0b70b91a 100644
--- a/pkgs/by-name/mu/muso/package.nix
+++ b/pkgs/by-name/mu/muso/package.nix
@@ -9,7 +9,9 @@
 
 rustPlatform.buildRustPackage {
   pname = "muso";
-  version = "unstable-2021-09-02";
+  version = "2.0.0-unstable-2021-09-02";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "quebin31";
