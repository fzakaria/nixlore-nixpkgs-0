From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ffmpeg-python: 0.2.0-unstable-2022-07-11 -> 0.2.0
Date: Fri, 29 Aug 2025 13:49:34 +0000
Message-ID: <438267.patch.ab246cf84f3e@nixpkgs.nixlore.dev>
In-Reply-To: <438267@nixpkgs.nixlore.dev>
References: <438267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438267/commits/ab246cf84f3e6d967aee33597d87238dd3cf8084
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ffmpeg-python/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ffmpeg-python/default.nix b/pkgs/development/python-modules/ffmpeg-python/default.nix
index b7ae441c9f7e..0f16a1320586 100644
--- a/pkgs/development/python-modules/ffmpeg-python/default.nix
+++ b/pkgs/development/python-modules/ffmpeg-python/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage {
   pname = "ffmpeg-python";
-  version = "0.2.0-unstable-2022-07-11";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
