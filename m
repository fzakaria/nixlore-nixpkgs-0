From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcsa: use pname instead of name
Date: Thu, 22 Jan 2026 08:34:50 +0000
Message-ID: <482607.patch.95d074ab6da6@nixpkgs.nixlore.dev>
In-Reply-To: <482607@nixpkgs.nixlore.dev>
References: <482607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482607/commits/95d074ab6da6b5a4714e301aaf51858a1f12d3f6
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcsa/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libcsa/package.nix b/pkgs/by-name/li/libcsa/package.nix
index a63ca0f55ea0..4b4dfb8635b8 100644
--- a/pkgs/by-name/li/libcsa/package.nix
+++ b/pkgs/by-name/li/libcsa/package.nix
@@ -5,7 +5,7 @@
   unstableGitUpdater,
 }:
 stdenv.mkDerivation (finalAttrs: {
-  name = "csa";
+  pname = "csa";
   version = "1.26-unstable-2024-03-22";
 
   src = fetchFromGitHub {
