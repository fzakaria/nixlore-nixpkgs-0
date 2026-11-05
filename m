From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aw-server-rust: add missing system libs
Date: Thu, 05 Nov 2026 23:03:03 +0000
Message-ID: <583811.patch.239b8543b17c@nixpkgs.nixlore.dev>
In-Reply-To: <583811@nixpkgs.nixlore.dev>
References: <583811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583811/commits/239b8543b17cdd3e6200dd1465c2175ba05f4d33
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/activitywatch/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/office/activitywatch/default.nix b/pkgs/applications/office/activitywatch/default.nix
index acba08e1a580..dde62850267b 100644
--- a/pkgs/applications/office/activitywatch/default.nix
+++ b/pkgs/applications/office/activitywatch/default.nix
@@ -7,6 +7,7 @@
   perl,
   openssl,
   rust-jemalloc-sys,
+  sqlite,
   python3,
   python3Packages,
   qt6,
@@ -211,6 +212,7 @@ rec {
     buildInputs = [
       openssl
       rust-jemalloc-sys
+      sqlite
     ];
 
     env.AW_WEBUI_DIR = aw-webui;
