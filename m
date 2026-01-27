From: "William Fish" <william.michael.fish@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add willfish
Date: Tue, 27 Jan 2026 16:55:35 +0000
Message-ID: <484441.patch.dec92d4a08c9@nixpkgs.nixlore.dev>
In-Reply-To: <484441@nixpkgs.nixlore.dev>
References: <484441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484441/commits/dec92d4a08c991873f0607e654c8641d1c0fcc04
X-GitHub-Login: willfish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 5 +++++
 pkgs/by-name/va/variety/package.nix | 1 +
 2 files changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 35856528656f..f12146861833 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28297,6 +28297,11 @@
     githubId = 5185341;
     name = "Will Cohen";
   };
+  willfish = {
+    github = "willfish";
+    githubId = 8156884;
+    name = "William Fish";
+  };
   willibutz = {
     email = "willibutz@posteo.de";
     github = "WilliButz";
diff --git a/pkgs/by-name/va/variety/package.nix b/pkgs/by-name/va/variety/package.nix
index d90041e44381..2b67481ff302 100644
--- a/pkgs/by-name/va/variety/package.nix
+++ b/pkgs/by-name/va/variety/package.nix
@@ -110,6 +110,7 @@ python3Packages.buildPythonApplication rec {
     maintainers = with lib.maintainers; [
       p3psi
       zfnmxt
+      willfish
     ];
   };
 }
