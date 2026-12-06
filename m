From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-m17n: 5.1.8 -> 5.1.9
Date: Sun, 06 Dec 2026 18:53:38 +0000
Message-ID: <598413.patch.50f33dfb4730@nixpkgs.nixlore.dev>
In-Reply-To: <598413@nixpkgs.nixlore.dev>
References: <598413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598413/commits/50f33dfb4730a162c7415c5bd7a1e74a451114be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-m17n/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-m17n/package.nix b/pkgs/by-name/fc/fcitx5-m17n/package.nix
index ea1f36e4b98e..952f3ce043d7 100644
--- a/pkgs/by-name/fc/fcitx5-m17n/package.nix
+++ b/pkgs/by-name/fc/fcitx5-m17n/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fcitx5-m17n";
-  version = "5.1.8";
+  version = "5.1.9";
 
   src = fetchFromGitHub {
     owner = "fcitx";
     repo = finalAttrs.pname;
     tag = finalAttrs.version;
-    hash = "sha256-jjwgTC1B+9fhvj0nau/pkA4l4gAzSTCSf+a9u5Kq3jA=";
+    hash = "sha256-PtX36x9n1q66jBzUbRve/9eOLmo8Lpp/Rs8U2NzsyjY=";
   };
 
   nativeBuildInputs = [
