From: "Dhananjay Balan" <mail@dbalan.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hid-t150: 0.8a -> 1.0
Date: Fri, 25 Sep 2026 21:14:40 +0000
Message-ID: <566960.patch.35998b005ded@nixpkgs.nixlore.dev>
In-Reply-To: <566960@nixpkgs.nixlore.dev>
References: <566960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566960/commits/35998b005ded30a9bc8fee415d56037ac167d55f
X-GitHub-Login: dbalan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/hid-t150/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/hid-t150/default.nix b/pkgs/os-specific/linux/hid-t150/default.nix
index 5e6a50531af1..ebd4ab1be780 100644
--- a/pkgs/os-specific/linux/hid-t150/default.nix
+++ b/pkgs/os-specific/linux/hid-t150/default.nix
@@ -8,14 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "hid-t150";
-  #https://github.com/scarburato/t150_driver/blob/165d0601e11576186c9416c40144927549ef804d/install.sh#L3
-  version = "0.8a";
+  version = "1.0";
 
   src = fetchFromGitHub {
     owner = "scarburato";
     repo = "t150_driver";
-    rev = "580b79b7b479076ba470fcc21fbd8484f5328546";
-    hash = "sha256-6xqm8500+yMXA/WonMv1JAOS/oIeSNDp9HFuYkEd03U=";
+    rev = "${version}";
+    hash = "sha256-cY9rRJ6flo6BqDhBZk6adK33GDfX0gP5agHLrJT+TJg=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
