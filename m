From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gdlauncher-carbon: add jdk25
Date: Thu, 03 Dec 2026 19:00:31 +0000
Message-ID: <597169.patch.9a2adcfdafdd@nixpkgs.nixlore.dev>
In-Reply-To: <597169@nixpkgs.nixlore.dev>
References: <597169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597169/commits/9a2adcfdafdd7e14ecb6bb3baae4c93923588f43
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gd/gdlauncher-carbon/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gd/gdlauncher-carbon/package.nix b/pkgs/by-name/gd/gdlauncher-carbon/package.nix
index 82927a9883aa..a6da926d0698 100644
--- a/pkgs/by-name/gd/gdlauncher-carbon/package.nix
+++ b/pkgs/by-name/gd/gdlauncher-carbon/package.nix
@@ -25,10 +25,12 @@
   jdk8,
   jdk17,
   jdk21,
+  jdk25,
   jdks ? [
     jdk8
     jdk17
     jdk21
+    jdk25
   ],
 }:
 
