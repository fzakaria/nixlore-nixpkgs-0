From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] multipass-gui: pin flutter to flutter332
Date: Thu, 14 Aug 2025 22:22:04 +0000
Message-ID: <433803.patch.efd8935cf869@nixpkgs.nixlore.dev>
In-Reply-To: <433803@nixpkgs.nixlore.dev>
References: <433803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433803/commits/efd8935cf8694765cd7b01bb25af208158f4bbeb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multipass/gui.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/multipass/gui.nix b/pkgs/by-name/mu/multipass/gui.nix
index 39fa7dd2ab16..eacb8962aa7b 100644
--- a/pkgs/by-name/mu/multipass/gui.nix
+++ b/pkgs/by-name/mu/multipass/gui.nix
@@ -5,7 +5,7 @@
   version,
 
   autoPatchelfHook,
-  flutter,
+  flutter332,
   gtkmm3,
   keybinder3,
   lib,
@@ -15,7 +15,7 @@
   protoc-gen-dart,
   qt6,
 }:
-flutter.buildFlutterApplication {
+flutter332.buildFlutterApplication {
   inherit version;
   pname = "multipass-gui";
   src = multipass_src;
