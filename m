From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gradle: drop unused inputs
Date: Fri, 23 Oct 2026 07:33:04 +0000
Message-ID: <577697.patch.f8fe06e0007e@nixpkgs.nixlore.dev>
In-Reply-To: <577697@nixpkgs.nixlore.dev>
References: <577697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577697/commits/f8fe06e0007ed38ae23529d4bdafd1838252bf58
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/gradle/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 2aec32f127a6..2e1a561cec24 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   gradle-native-platform ? null,
   jdk11,
-  jdk17,
   jdk21,
   jdk25,
   nix-update-script,
