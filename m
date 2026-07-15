From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ayu-theme-gtk: fix version scheme
Date: Wed, 15 Jul 2026 23:28:39 +0000
Message-ID: <542402.patch.fc8e5a02baf3@nixpkgs.nixlore.dev>
In-Reply-To: <542402@nixpkgs.nixlore.dev>
References: <542402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542402/commits/fc8e5a02baf3bcdd99dc8fe2098d7de94528ccdd
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ay/ayu-theme-gtk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ay/ayu-theme-gtk/package.nix b/pkgs/by-name/ay/ayu-theme-gtk/package.nix
index 1c940f891706..0adbe78f3fd8 100644
--- a/pkgs/by-name/ay/ayu-theme-gtk/package.nix
+++ b/pkgs/by-name/ay/ayu-theme-gtk/package.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation rec {
   pname = "ayu-theme-gtk";
-  version = "unstable-2017-05-12";
+  version = "0-unstable-2017-05-12";
 
   src = fetchFromGitHub {
     owner = "dnordstrom";
