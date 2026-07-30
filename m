From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wsjtz: 2.0.18 -> 2.0.9
Date: Thu, 30 Jul 2026 09:02:46 +0000
Message-ID: <547357.patch.9650a88d6be4@nixpkgs.nixlore.dev>
In-Reply-To: <547357@nixpkgs.nixlore.dev>
References: <547357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547357/commits/9650a88d6be4ee30ef0ebf370b9f1d0fae985c2a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ws/wsjtz/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ws/wsjtz/package.nix b/pkgs/by-name/ws/wsjtz/package.nix
index 46cb703b9ee4..adc449e4e9fb 100644
--- a/pkgs/by-name/ws/wsjtz/package.nix
+++ b/pkgs/by-name/ws/wsjtz/package.nix
@@ -7,13 +7,13 @@
 wsjtx.overrideAttrs (
   finalAttrs: old: {
     pname = "wsjtz";
-    version = "2.0.18";
+    version = "2.0.9";
 
     src = fetchFromGitHub {
       owner = "sq9fve";
       repo = "wsjt-z";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-YxO4pSdKKeO0Ye7Ay/0gdjPvceLbC5eMQk1ZBh1ZHCw=";
+      hash = "sha256-3E8iyU8bNjiReYrLrN/8mlol3P5TJjmFplVVj4536Io=";
     };
 
     postInstall = ''
