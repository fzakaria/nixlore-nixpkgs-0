From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] esphome: remove platformio from dependencies
Date: Thu, 23 Jul 2026 11:20:42 +0000
Message-ID: <544837.patch.0f8bcd1f4ea7@nixpkgs.nixlore.dev>
In-Reply-To: <544837@nixpkgs.nixlore.dev>
References: <544837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544837/commits/0f8bcd1f4ea7b8ef7a1e2ae896a35a7eeb4343ac
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esphome/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index 30c043b0c5b0..7311e4034bdb 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -85,7 +85,6 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     jinja2
     paho-mqtt
     pillow
-    platformio
     puremagic
     py7zr
     pyparsing
