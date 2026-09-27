From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] libnvme: remove Python bindings
Date: Sun, 27 Sep 2026 20:41:04 +0000
Message-ID: <567637.patch.596171301538@nixpkgs.nixlore.dev>
In-Reply-To: <567637@nixpkgs.nixlore.dev>
References: <567637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567637/commits/596171301538da06024eca7f57681e35fe60bfa5
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presumably unused because the module was simply placed in out.
---
 pkgs/by-name/li/libnvme/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libnvme/package.nix b/pkgs/by-name/li/libnvme/package.nix
index 83e3266b0170..43c3659c146b 100644
--- a/pkgs/by-name/li/libnvme/package.nix
+++ b/pkgs/by-name/li/libnvme/package.nix
@@ -51,12 +51,11 @@ stdenv.mkDerivation (finalAttrs: {
     json_c
     openssl
     systemd
-    python3
   ];
 
   mesonFlags =
     lib.mapAttrsToList lib.mesonEnable {
-      python = true;
+      python = false;
       openssl = true;
       libdbus = false;
       json-c = true;
