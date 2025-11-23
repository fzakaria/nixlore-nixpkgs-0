From: =?utf-8?q?Jaakko_Sir=C3=A9n?= <jaakko.s@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gemini-cli-bin: 0.16.0 -> 0.17.1
Date: Sun, 23 Nov 2025 12:02:03 +0000
Message-ID: <464246.patch.5d7b157f6283@nixpkgs.nixlore.dev>
In-Reply-To: <464246@nixpkgs.nixlore.dev>
References: <464246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464246/commits/5d7b157f6283e068334f23d8255a2405b9590280
X-GitHub-Login: Jaakkonen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gemini-cli-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gemini-cli-bin/package.nix b/pkgs/by-name/ge/gemini-cli-bin/package.nix
index 45132b79ec46..3f7780ef1564 100644
--- a/pkgs/by-name/ge/gemini-cli-bin/package.nix
+++ b/pkgs/by-name/ge/gemini-cli-bin/package.nix
@@ -8,11 +8,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gemini-cli-bin";
-  version = "0.16.0";
+  version = "0.17.1";
 
   src = fetchurl {
     url = "https://github.com/google-gemini/gemini-cli/releases/download/v${finalAttrs.version}/gemini.js";
-    hash = "sha256-BL+qIQgqqVuOQzCVjS9lnExijM0XDj5v3+RPkbspw9Q=";
+    hash = "sha256-TKuI7UC9ofUzRZFqdjY2LEiagjdE2IC471iXkhUCAyw=";
   };
 
   dontUnpack = true;
