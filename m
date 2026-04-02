From: "Niklas Thorild" <niklas@thorild.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qidi-studio: fix 2.05.01.52 hash
Date: Thu, 02 Apr 2026 14:15:22 +0000
Message-ID: <506024.patch.933a0b546156@nixpkgs.nixlore.dev>
In-Reply-To: <506024@nixpkgs.nixlore.dev>
References: <506024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506024/commits/933a0b546156aa7c744d4434bcb8bc23bf52879b
X-GitHub-Login: niklasthorild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qi/qidi-studio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qi/qidi-studio/package.nix b/pkgs/by-name/qi/qidi-studio/package.nix
index 78e70b4c62cd..4327638f25f9 100644
--- a/pkgs/by-name/qi/qidi-studio/package.nix
+++ b/pkgs/by-name/qi/qidi-studio/package.nix
@@ -11,7 +11,7 @@ let
 
   src = fetchurl {
     url = "https://github.com/QIDITECH/QIDIStudio/releases/download/v${version}/QIDIStudio_v0${version}_Ubuntu24.AppImage";
-    hash = "sha256-ikLqTei2smj++AbzNOOwW5PGy2zxmdAvXUQJ1YQ4zMU=";
+    hash = "sha256-bjQsLWuBcA9rWwX8UICgh0SKJ3zQe1oZWcqf7buoe6E=";
   };
 
   appimageContents = appimageTools.extract {
