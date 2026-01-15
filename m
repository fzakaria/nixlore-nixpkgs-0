From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wivrn: remove onnxruntime dependency
Date: Thu, 15 Jan 2026 05:27:34 +0000
Message-ID: <480254.patch.63c31e5144d6@nixpkgs.nixlore.dev>
In-Reply-To: <480254@nixpkgs.nixlore.dev>
References: <480254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480254/commits/63c31e5144d6c09343e68aa59aa391c96596285e
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
