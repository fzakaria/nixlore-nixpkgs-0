From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python314Packages.napari-plugin-engine: add changelog to meta
Date: Sun, 15 Feb 2026 07:44:52 +0000
Message-ID: <490596.patch.8d2bca579833@nixpkgs.nixlore.dev>
In-Reply-To: <490596@nixpkgs.nixlore.dev>
References: <490596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490596/commits/8d2bca5798330a42c3694d33887effcc22c57d21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/napari-plugin-engine/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/napari-plugin-engine/default.nix b/pkgs/development/python-modules/napari-plugin-engine/default.nix
index 871bac9ed3ac..c72eb2a9cd25 100644
--- a/pkgs/development/python-modules/napari-plugin-engine/default.nix
+++ b/pkgs/development/python-modules/napari-plugin-engine/default.nix
@@ -27,6 +27,7 @@ buildPythonPackage rec {
   meta = {
     description = "First generation napari plugin engine";
     homepage = "https://github.com/napari/napari-plugin-engine";
+    changelog = "https://github.com/napari/napari-plugin-engine/releases/tag/v{src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ SomeoneSerge ];
   };
