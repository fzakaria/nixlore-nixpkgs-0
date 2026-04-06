From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextcloud31Packages.apps.recognize: drop
Date: Mon, 06 Apr 2026 18:07:34 +0000
Message-ID: <507337.patch.438e2fa7944e@nixpkgs.nixlore.dev>
In-Reply-To: <507337@nixpkgs.nixlore.dev>
References: <507337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507337/commits/438e2fa7944ee33aa6a43ab5e0ae174fab8ac5c5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/apps/recognize.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index 93a5db0a52cd..75d5b1f27f29 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -17,11 +17,6 @@
 let
   nodejs = nodejs_22;
   latestVersionForNc = {
-    "31" = {
-      version = "9.0.9";
-      appHash = "sha256-JyxECdAjg+f62hccPUuQ7dFknzETs/JvTB6y5hkbH1M=";
-      modelHash = "sha256-xqCYMJYCk1fZ9ZnIW+hmB0AWrn9APNdu1hk6id6MQQY=";
-    };
     "32" = {
       version = "10.0.7";
       appHash = "sha256-quuH9ZNQhvlJ6SsFeboVIrMtF9K6ckpQkXb9OXDvFm8=";
