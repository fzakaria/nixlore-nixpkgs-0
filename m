From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wivrn: remove onnxruntime dependency
Date: Sat, 14 Feb 2026 22:14:24 +0000
Message-ID: <490523.patch.1b58abf09b52@nixpkgs.nixlore.dev>
In-Reply-To: <490523@nixpkgs.nixlore.dev>
References: <490523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490523/commits/1b58abf09b52e96eb5634af5cce2379cf5164698
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 63c31e5144d6c09343e68aa59aa391c96596285e)
---
 pkgs/by-name/wi/wivrn/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
index 4fff8ecfad5e..19666c8865fe 100644
--- a/pkgs/by-name/wi/wivrn/package.nix
+++ b/pkgs/by-name/wi/wivrn/package.nix
@@ -130,7 +130,6 @@ stdenv.mkDerivation (finalAttrs: {
     libXrandr
     nlohmann_json
     openxr-loader
-    onnxruntime
     pipewire
     qt6.qtbase
     qt6.qtsvg
