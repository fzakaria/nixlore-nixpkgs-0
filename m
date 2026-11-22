From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pym3u8downloader: 0.1.8 -> 0.1.9
Date: Sun, 22 Nov 2026 09:03:14 +0000
Message-ID: <591649.patch.5a631ffb1d55@nixpkgs.nixlore.dev>
In-Reply-To: <591649@nixpkgs.nixlore.dev>
References: <591649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591649/commits/5a631ffb1d557946b3ca96a86c60c44fd4fa20c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pym3u8downloader/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pym3u8downloader/default.nix b/pkgs/development/python-modules/pym3u8downloader/default.nix
index c277d4dc8502..6dff6203c112 100644
--- a/pkgs/development/python-modules/pym3u8downloader/default.nix
+++ b/pkgs/development/python-modules/pym3u8downloader/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pym3u8downloader";
-  version = "0.1.8";
+  version = "0.1.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "coldsofttech";
     repo = "pym3u8downloader";
     tag = version;
-    hash = "sha256-VfNzHysvEVUNx8OK28v2l3QYTMn0ydE/LH+DBXpLfE8=";
+    hash = "sha256-ylUxHG7iyY8f0SG3f1af9elL41Gj3LAjwMtUhI4cIIw=";
   };
 
   build-system = [ setuptools ];
