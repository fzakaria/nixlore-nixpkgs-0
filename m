From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] alpaca: fix the integrated web-browser
Date: Wed, 12 Nov 2025 01:56:51 +0000
Message-ID: <460830.patch.f53dac859317@nixpkgs.nixlore.dev>
In-Reply-To: <460830@nixpkgs.nixlore.dev>
References: <460830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460830/commits/f53dac85931735abd21bde46a900d220b05bcb9a
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alpaca/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/al/alpaca/package.nix b/pkgs/by-name/al/alpaca/package.nix
index 5747a7b8a68e..2b9f22054ea4 100644
--- a/pkgs/by-name/al/alpaca/package.nix
+++ b/pkgs/by-name/al/alpaca/package.nix
@@ -20,6 +20,7 @@
   libportal,
   webkitgtk_6_0,
   pipewire,
+  glib-networking,
 }:
 
 let
@@ -60,6 +61,7 @@ pythonPackages.buildPythonApplication rec {
     libportal
     webkitgtk_6_0
     pipewire # pipewiresrc
+    glib-networking
   ];
 
   dependencies =
