From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] libhsts: link update script
Date: Mon, 28 Jul 2025 19:08:34 +0000
Message-ID: <429170.patch.483a4853a57d@nixpkgs.nixlore.dev>
In-Reply-To: <429170@nixpkgs.nixlore.dev>
References: <429170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429170/commits/483a4853a57da8cebdb01524ebc6a31ee376c3a8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhsts/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libhsts/package.nix b/pkgs/by-name/li/libhsts/package.nix
index 388e491b8fa1..9546b652d021 100644
--- a/pkgs/by-name/li/libhsts/package.nix
+++ b/pkgs/by-name/li/libhsts/package.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation rec {
     python3
   ];
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Library to easily check a domain against the Chromium HSTS Preload list";
     mainProgram = "hsts";
