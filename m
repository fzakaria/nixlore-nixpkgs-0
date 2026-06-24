From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] netpeek: set __structuredAttrs
Date: Wed, 24 Jun 2026 13:47:35 +0000
Message-ID: <534953.patch.1890b88ebcff@nixpkgs.nixlore.dev>
In-Reply-To: <534953@nixpkgs.nixlore.dev>
References: <534953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534953/commits/1890b88ebcff984beb8004896bb561e73bd74239
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dcf6a8c0ee3ced62d267f3d6fdcadf0fc398b892)
---
 pkgs/by-name/ne/netpeek/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/netpeek/package.nix b/pkgs/by-name/ne/netpeek/package.nix
index 23564c756a7a..f4442e1908a4 100644
--- a/pkgs/by-name/ne/netpeek/package.nix
+++ b/pkgs/by-name/ne/netpeek/package.nix
@@ -17,6 +17,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "0.2.7";
   pyproject = false;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "ZingyTomato";
     repo = "NetPeek";
