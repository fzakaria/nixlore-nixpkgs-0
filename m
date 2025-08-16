From: "Valentin Bruch" <software@vbruch.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamerpresenter: change repository source to new location
Date: Sat, 16 Aug 2025 13:16:18 +0000
Message-ID: <434231.patch.e60c8b708884@nixpkgs.nixlore.dev>
In-Reply-To: <434231@nixpkgs.nixlore.dev>
References: <434231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434231/commits/e60c8b708884e015766fc74fd66025d6af9a5222
X-GitHub-Login: stiglers-eponym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repository is transferred to a GitHub organization. Adjust the source accordingly
---
 pkgs/applications/office/beamerpresenter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/beamerpresenter/default.nix b/pkgs/applications/office/beamerpresenter/default.nix
index b9e5b3a0308a..e5fde0833bde 100644
--- a/pkgs/applications/office/beamerpresenter/default.nix
+++ b/pkgs/applications/office/beamerpresenter/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   version = "0.2.6";
 
   src = fetchFromGitHub {
-    owner = "stiglers-eponym";
+    owner = "beamerpresenter";
     repo = "BeamerPresenter";
     rev = "v${version}";
     hash = "sha256-sPeWlPkWOPfLAoAC/+T7nyhPqvoaZg6aMOIVLjMqd2k=";
@@ -90,7 +90,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Modular multi screen pdf presentation viewer";
-    homepage = "https://github.com/stiglers-eponym/BeamerPresenter";
+    homepage = "https://github.com/beamerpresenter/BeamerPresenter";
     license = with licenses; [
       agpl3Only
       gpl3Plus
