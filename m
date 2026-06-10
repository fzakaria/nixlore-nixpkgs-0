From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] netpeek: set __structuredAttrs
Date: Wed, 10 Jun 2026 11:10:04 +0000
Message-ID: <530310.patch.dcf6a8c0ee3c@nixpkgs.nixlore.dev>
In-Reply-To: <530310@nixpkgs.nixlore.dev>
References: <530310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530310/commits/dcf6a8c0ee3ced62d267f3d6fdcadf0fc398b892
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
