From: "Minegame YTB" <53137994+minegameYTB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prismlauncher: add jdk25 support
Date: Wed, 11 Feb 2026 23:20:46 +0000
Message-ID: <489574.patch.d58ec3a3672d@nixpkgs.nixlore.dev>
In-Reply-To: <489574@nixpkgs.nixlore.dev>
References: <489574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489574/commits/d58ec3a3672d3f20062d9739128f25de1d3fb39d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fa1c3479a64ddf680c846dc1af05d3c0e64172f3)
---
 pkgs/by-name/pr/prismlauncher/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
index b1a27bcfbb9f..b082eceefb91 100644
--- a/pkgs/by-name/pr/prismlauncher/package.nix
+++ b/pkgs/by-name/pr/prismlauncher/package.nix
@@ -6,6 +6,7 @@
   glfw3-minecraft,
   jdk17,
   jdk21,
+  jdk25,
   jdk8,
   kdePackages,
   lib,
@@ -34,6 +35,7 @@
   controllerSupport ? stdenv.hostPlatform.isLinux,
   gamemodeSupport ? stdenv.hostPlatform.isLinux,
   jdks ? [
+    jdk25
     jdk21
     jdk17
     jdk8
