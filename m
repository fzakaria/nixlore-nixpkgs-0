From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-rover: 2026.2.1 -> 2026.2.3
Date: Tue, 06 Oct 2026 04:06:42 +0000
Message-ID: <570745.patch.b75f3cfe6c63@nixpkgs.nixlore.dev>
In-Reply-To: <570745@nixpkgs.nixlore.dev>
References: <570745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570745/commits/b75f3cfe6c6377b0df085ad028994205d31dfd00
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-rover/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ru/rust-rover/package.nix b/pkgs/by-name/ru/rust-rover/package.nix
index edefcec6e2a9..3c3821251b4e 100644
--- a/pkgs/by-name/ru/rust-rover/package.nix
+++ b/pkgs/by-name/ru/rust-rover/package.nix
@@ -19,16 +19,16 @@ let
   # update-script-start: urls
   urls = {
     x86_64-linux = {
-      url = "https://download.jetbrains.com/rustrover/RustRover-2026.2.1.tar.gz";
-      hash = "sha256-/XuqMqaynPhnu4r8BewAHh/KdAgngZJUFhG9XT9IL1s=";
+      url = "https://download.jetbrains.com/rustrover/RustRover-2026.2.3.tar.gz";
+      hash = "sha256-+sDVAwcwHs22mZj+6zOPEoepbpwC0gUWXsTh2MDtQKY=";
     };
     aarch64-linux = {
-      url = "https://download.jetbrains.com/rustrover/RustRover-2026.2.1-aarch64.tar.gz";
-      hash = "sha256-M90sp/Coyb49V87gX9AVP7C087HkxrTo5ZN4I3RrpNw=";
+      url = "https://download.jetbrains.com/rustrover/RustRover-2026.2.3-aarch64.tar.gz";
+      hash = "sha256-ki+LKA8VBo6rvNcx5/IFmYDYJ1MPfvC0TvwKWRG/Yjg=";
     };
     aarch64-darwin = {
-      url = "https://download.jetbrains.com/rustrover/RustRover-2026.2.1-aarch64.dmg";
-      hash = "sha256-vz7DY+BgjLYIBE5KUCJ7AuZtMTppEuHmcTJOOT+ElRM=";
+      url = "https://download.jetbrains.com/rustrover/RustRover-2026.2.3-aarch64.dmg";
+      hash = "sha256-f1yhrXV4YGwYJnG5hxYO/YCITDvptV6f63axFQ2AKd0=";
     };
   };
   # update-script-end: urls
@@ -42,8 +42,8 @@ jetbrains.mkJetBrainsProduct {
   product = "RustRover";
 
   # update-script-start: version
-  version = "2026.2.1";
-  buildNumber = "262.9437.161";
+  version = "2026.2.3";
+  buildNumber = "262.10968.75";
   # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
