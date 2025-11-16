From: "Jordan Bravo" <jordan@bravo.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustdress: 0.5.2 -> 0.6.3
Date: Sun, 16 Nov 2025 02:28:29 +0000
Message-ID: <462120.patch.1402c0eafe47@nixpkgs.nixlore.dev>
In-Reply-To: <462120@nixpkgs.nixlore.dev>
References: <462120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462120/commits/1402c0eafe47c407bf67935713de81474288a39f
X-GitHub-Login: jordan-bravo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustdress/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rustdress/package.nix b/pkgs/by-name/ru/rustdress/package.nix
index 27ac2b33562c..3775762a71c7 100644
--- a/pkgs/by-name/ru/rustdress/package.nix
+++ b/pkgs/by-name/ru/rustdress/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rustdress";
-  version = "0.5.2";
+  version = "0.6.3";
 
   src = fetchFromGitHub {
     owner = "niteshbalusu11";
     repo = "rustdress";
     tag = "v${version}";
-    hash = "sha256-XEXvAAnktr7gfk3y8kLtrVmg0slx5wc4dCCWT2r+Wj0=";
+    hash = "sha256-vADuzT1q6nzNMtSykhmfaX6SMkWxQHHpKD/NrfWsCgI=";
   };
 
-  cargoHash = "sha256-COuHTjEy/VkfVd2/kjTKw1kiJI0XC72TEXaS8lVXsAQ=";
+  cargoHash = "sha256-LyWVuy/b1oaeBL2s1VUXHJefcgg13JqqEh24WSdk5nI=";
 
   nativeBuildInputs = [
     cmake
