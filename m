From: "Alexander A. Klimov" <alexander.klimov@icinga.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icinga2: build with -DCMAKE_CXX_STANDARD=20
Date: Tue, 10 Nov 2026 10:45:31 +0000
Message-ID: <586041.patch.29c0293997b8@nixpkgs.nixlore.dev>
In-Reply-To: <586041@nixpkgs.nixlore.dev>
References: <586041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586041/commits/29c0293997b82b72cd1be6a655626b3e7185ce4f
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes builds against abseil-cpp 20260817.
---
 pkgs/by-name/ic/icinga2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ic/icinga2/package.nix b/pkgs/by-name/ic/icinga2/package.nix
index 8454e364af6a..f29fec8cd009 100644
--- a/pkgs/by-name/ic/icinga2/package.nix
+++ b/pkgs/by-name/ic/icinga2/package.nix
@@ -77,6 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
       "-DICINGA2_GROUP=icinga2"
       "-DICINGA2_GIT_VERSION_INFO=OFF"
       "-DUSE_SYSTEMD=ON"
+      "-DCMAKE_CXX_STANDARD=20"
     ];
 
   outputs = [
