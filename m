From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftformat: 0.60.1 -> 0.61.0
Date: Sun, 12 Apr 2026 06:07:46 +0000
Message-ID: <509184.patch.b6f41df2d397@nixpkgs.nixlore.dev>
In-Reply-To: <509184@nixpkgs.nixlore.dev>
References: <509184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509184/commits/b6f41df2d39768c69f463497b481a97a74165dc5
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swiftformat/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sw/swiftformat/package.nix b/pkgs/by-name/sw/swiftformat/package.nix
index e108dbc517df..4ff0ac0dafb8 100644
--- a/pkgs/by-name/sw/swiftformat/package.nix
+++ b/pkgs/by-name/sw/swiftformat/package.nix
@@ -1,24 +1,21 @@
 {
-  stdenv,
   lib,
   fetchFromGitHub,
   swift,
-  swiftformat,
   swiftpm,
-  testers,
   versionCheckHook,
   nix-update-script,
 }:
 
 swift.stdenv.mkDerivation rec {
   pname = "swiftformat";
-  version = "0.60.1";
+  version = "0.61.0";
 
   src = fetchFromGitHub {
     owner = "nicklockwood";
     repo = "SwiftFormat";
     rev = version;
-    sha256 = "sha256-IOtp+TBcWPb6RR47AoITtR+7xAulP+ZQcWukX5YYnVc=";
+    sha256 = "sha256-+57Cuok7hIXaTZi699sIoqORFgFWEXfzl8P4sJkwFNE=";
   };
 
   nativeBuildInputs = [
