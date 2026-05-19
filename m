From: "Michael Leuchtenburg" <michael@slashhome.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapid-photo-downloader: change homepage to correct URL
Date: Tue, 19 May 2026 21:24:54 +0000
Message-ID: <522073.patch.d03df73102bb@nixpkgs.nixlore.dev>
In-Reply-To: <522073@nixpkgs.nixlore.dev>
References: <522073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522073/commits/d03df73102bb506531a5e9fd54779c0b75889bdd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

www.damonlynch.net returns a TLS certificate with the wrong CN, resulting in a browser error. The domain without the www returns a good TLS certificate. It's also the URL used on the project's GitHub.

(cherry picked from commit ebd10219ba41619584a31b8ca7088304a006188c)
---
 pkgs/by-name/ra/rapid-photo-downloader/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/rapid-photo-downloader/package.nix b/pkgs/by-name/ra/rapid-photo-downloader/package.nix
index 8e86020d2354..137bbd544338 100644
--- a/pkgs/by-name/ra/rapid-photo-downloader/package.nix
+++ b/pkgs/by-name/ra/rapid-photo-downloader/package.nix
@@ -133,7 +133,7 @@ python3Packages.buildPythonApplication rec {
   meta = {
     description = "Photo and video importer for cameras, phones, and memory cards";
     mainProgram = "rapid-photo-downloader";
-    homepage = "https://www.damonlynch.net/rapid/";
+    homepage = "https://damonlynch.net/rapid/";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ philipdb ];
