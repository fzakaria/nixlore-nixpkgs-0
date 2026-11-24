From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libcpuid: enable structuredAttrs
Date: Tue, 24 Nov 2026 12:48:25 +0000
Message-ID: <592554.patch.799ff8fa7181@nixpkgs.nixlore.dev>
In-Reply-To: <592554@nixpkgs.nixlore.dev>
References: <592554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592554/commits/799ff8fa718158ec429540a18b729f1781ceca99
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcpuid/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libcpuid/package.nix b/pkgs/by-name/li/libcpuid/package.nix
index 944a410cd189..1577a50c68b0 100644
--- a/pkgs/by-name/li/libcpuid/package.nix
+++ b/pkgs/by-name/li/libcpuid/package.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://libcpuid.sourceforge.net/";
     description = "Small C library for CPU detection and feature extraction";
