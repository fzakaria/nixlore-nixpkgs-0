From: "Anton Curanz" <anton@curanz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iterm2: 3.5.14 -> 3.6.0
Date: Tue, 16 Sep 2025 16:50:11 +0000
Message-ID: <443502.patch.62146b069582@nixpkgs.nixlore.dev>
In-Reply-To: <443502@nixpkgs.nixlore.dev>
References: <443502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443502/commits/62146b0695827b369e1af78ba4cea5a366e60699
X-GitHub-Login: antoncuranz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/iterm2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/it/iterm2/package.nix b/pkgs/by-name/it/iterm2/package.nix
index b441940fb430..199911c7efc4 100644
--- a/pkgs/by-name/it/iterm2/package.nix
+++ b/pkgs/by-name/it/iterm2/package.nix
@@ -15,13 +15,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "iterm2";
-  version = "3.5.14";
+  version = "3.6.0";
 
   src = fetchzip {
     url = "https://iterm2.com/downloads/stable/iTerm2-${
       lib.replaceStrings [ "." ] [ "_" ] version
     }.zip";
-    hash = "sha256-cF7gg4kT0z/7Qu7d6AyXpnvrSQ937JbFUgpXw5F4AWE=";
+    hash = "";
   };
 
   dontFixup = true;
