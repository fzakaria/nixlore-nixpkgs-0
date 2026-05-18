From: "Michael Leuchtenburg" <michael@slashhome.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapid-photo-downloader: change homepage to correct URL
Date: Mon, 18 May 2026 12:46:02 +0000
Message-ID: <521563.patch.ebd10219ba41@nixpkgs.nixlore.dev>
In-Reply-To: <521563@nixpkgs.nixlore.dev>
References: <521563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521563/commits/ebd10219ba41619584a31b8ca7088304a006188c
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

www.damonlynch.net returns a TLS certificate with the wrong CN, resulting in a browser error. The domain without the www returns a good TLS certificate. It's also the URL used on the project's GitHub.
---
 pkgs/by-name/ra/rapid-photo-downloader/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/rapid-photo-downloader/package.nix b/pkgs/by-name/ra/rapid-photo-downloader/package.nix
index fd4d1d4f2a43..e676aeba5b12 100644
--- a/pkgs/by-name/ra/rapid-photo-downloader/package.nix
+++ b/pkgs/by-name/ra/rapid-photo-downloader/package.nix
@@ -125,7 +125,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   meta = {
     description = "Photo and video importer for cameras, phones, and memory cards";
     mainProgram = "rapid-photo-downloader";
-    homepage = "https://www.damonlynch.net/rapid/";
+    homepage = "https://damonlynch.net/rapid/";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ philipdb ];
