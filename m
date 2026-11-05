From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] woff2: enable structuredAttrs
Date: Thu, 05 Nov 2026 10:28:55 +0000
Message-ID: <583559.patch.88e130ec468b@nixpkgs.nixlore.dev>
In-Reply-To: <583559@nixpkgs.nixlore.dev>
References: <583559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583559/commits/88e130ec468b73e697cc7432bf158d68b39cd8d7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/woff2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wo/woff2/package.nix b/pkgs/by-name/wo/woff2/package.nix
index 2b5f2727281d..11c871e0de7f 100644
--- a/pkgs/by-name/wo/woff2/package.nix
+++ b/pkgs/by-name/wo/woff2/package.nix
@@ -56,6 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
         'cmake_minimum_required(VERSION 3.10)'
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Webfont compression reference code";
     homepage = "https://github.com/google/woff2";
