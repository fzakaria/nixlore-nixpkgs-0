From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unsloth-desktop: 0.1.808-beta -> 0.1.916-beta
Date: Sun, 08 Nov 2026 15:16:38 +0000
Message-ID: <584970.patch.86e7d90594a0@nixpkgs.nixlore.dev>
In-Reply-To: <584970@nixpkgs.nixlore.dev>
References: <584970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584970/commits/86e7d90594a0f1dce83f4d8f2ac60309993011cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unsloth-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unsloth-desktop/package.nix b/pkgs/by-name/un/unsloth-desktop/package.nix
index ea17c3fc3151..0eddf90f5910 100644
--- a/pkgs/by-name/un/unsloth-desktop/package.nix
+++ b/pkgs/by-name/un/unsloth-desktop/package.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  version = "0.1.808-beta";
+  version = "0.1.916-beta";
 
   unsloth-desktop-unwrapped = stdenv.mkDerivation {
     pname = "unsloth-desktop-unwrapped";
@@ -18,7 +18,7 @@ let
 
     src = fetchurl {
       url = "https://github.com/unslothai/unsloth/releases/download/v${version}/Unsloth-Desktop-Ubuntu.deb";
-      hash = "sha256-cyKUax4L5foIOT6RyOeGnbH72kpLFKjWtYv0cJszkLw=";
+      hash = "sha256-3Co+2g1l35xU5W9RrkFQkcljGTRuqH0cFbXNC7xMnb8=";
     };
 
     nativeBuildInputs = [ dpkg ];
