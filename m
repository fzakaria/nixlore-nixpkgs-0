From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] livekit-ingress: 1.5.0 -> 1.6.0
Date: Thu, 05 Nov 2026 20:31:34 +0000
Message-ID: <583777.patch.6f948e5d980a@nixpkgs.nixlore.dev>
In-Reply-To: <583777@nixpkgs.nixlore.dev>
References: <583777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583777/commits/6f948e5d980abe290a11cf7558aac563e56d1735
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livekit-ingress/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/livekit-ingress/package.nix b/pkgs/by-name/li/livekit-ingress/package.nix
index 8d25c88b6d37..30cd6714c488 100644
--- a/pkgs/by-name/li/livekit-ingress/package.nix
+++ b/pkgs/by-name/li/livekit-ingress/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "livekit-ingress";
-  version = "1.5.0";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "livekit";
     repo = "ingress";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Xg69NfsEWJEJcRcLBkMgBmCEIVhSe1wjxWxBbO1k1e0=";
+    hash = "sha256-rvfBg9i2KlqBDM7GoiU3YzKI/IiocBWM42reAWrag7g=";
   };
 
-  vendorHash = "sha256-n8QT+wRCxFq9vcclsOnLjc0NG2NJTgo2ouqXedSdKvQ=";
+  vendorHash = "sha256-YKwtohomUS8Z+ssfdhR0yzXKJnwQ9tLFXMirbathDDg=";
 
   subPackages = [ "cmd/server" ];
 
