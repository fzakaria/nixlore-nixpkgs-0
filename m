From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ax25-tools: move to finalAttrs
Date: Fri, 05 Sep 2025 14:16:15 +0000
Message-ID: <440432.patch.2038053f5cb2@nixpkgs.nixlore.dev>
In-Reply-To: <440432@nixpkgs.nixlore.dev>
References: <440432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440432/commits/2038053f5cb27bcc129f0c02e4577e4d33e93703
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ax/ax25-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ax/ax25-tools/package.nix b/pkgs/by-name/ax/ax25-tools/package.nix
index 12e4b8c450e6..649851fcd69b 100644
--- a/pkgs/by-name/ax/ax25-tools/package.nix
+++ b/pkgs/by-name/ax/ax25-tools/package.nix
@@ -6,7 +6,7 @@
   libax25,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ax25-tools";
   version = "0.0.10-rc5";
 
@@ -37,4 +37,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ sarcasticadmin ];
     platforms = platforms.linux;
   };
-}
+})
