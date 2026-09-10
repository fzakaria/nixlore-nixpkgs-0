From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kdePackages.cxx-rust-cssparser: 1.0.0 -> 1.1.0
Date: Thu, 10 Sep 2026 17:07:34 +0000
Message-ID: <561955.patch.5d51d74e594d@nixpkgs.nixlore.dev>
In-Reply-To: <561955@nixpkgs.nixlore.dev>
References: <561955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561955/commits/5d51d74e594dfe9fee3c19ada9270b675982a4b4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/misc/cxx-rust-cssparser/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/kde/misc/cxx-rust-cssparser/default.nix b/pkgs/kde/misc/cxx-rust-cssparser/default.nix
index 17b0cf8a5f0e..6d229cb2b9d4 100644
--- a/pkgs/kde/misc/cxx-rust-cssparser/default.nix
+++ b/pkgs/kde/misc/cxx-rust-cssparser/default.nix
@@ -11,14 +11,14 @@
 
 mkKdeDerivation rec {
   pname = "cxx-rust-cssparser";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "libraries";
     repo = "cxx-rust-cssparser";
     tag = "v${version}";
-    hash = "sha256-zYY9GmQb/Qbbu8AhOGHfrrQ563cIrnx9KMGkdledURw=";
+    hash = "sha256-0GO299lTzKh6YwNytuDHu+JlBT+d9E4R1VDWrXueVlM=";
   };
 
   extraNativeBuildInputs = [
@@ -41,7 +41,7 @@ mkKdeDerivation rec {
       src
       cargoRoot
       ;
-    hash = "sha256-CdOvP7VxS2JMD3MlRtc6QNUCGiVMGxiKayLG6vn6n+8=";
+    hash = "sha256-Ukb/LbMMHfeazHiTpwKKAZV2nx5tXZZxJYbLGe9RaVM=";
   };
 
   dontWrapQtApps = true;
