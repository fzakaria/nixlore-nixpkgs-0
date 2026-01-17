From: =?utf-8?q?Nam_Kh=C3=A1nh?= <102988626+IdaCryze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] naps2: add libtiff to runtimeDeps
Date: Sat, 17 Jan 2026 22:12:58 +0000
Message-ID: <481158.patch.7805b1149e89@nixpkgs.nixlore.dev>
In-Reply-To: <481158@nixpkgs.nixlore.dev>
References: <481158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481158/commits/7805b1149e89cf041ddccb7342fb23ac67800945
X-GitHub-Login: IdaCryze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/naps2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/na/naps2/package.nix b/pkgs/by-name/na/naps2/package.nix
index 003436adb4c7..03a6338a37fd 100644
--- a/pkgs/by-name/na/naps2/package.nix
+++ b/pkgs/by-name/na/naps2/package.nix
@@ -10,6 +10,7 @@
   glib,
   sane-backends,
   libnotify,
+  libtiff,
 }:
 
 buildDotnetModule rec {
@@ -49,6 +50,7 @@ buildDotnetModule rec {
     glib
     sane-backends
     libnotify
+    libtiff
   ];
 
   postInstall = ''
