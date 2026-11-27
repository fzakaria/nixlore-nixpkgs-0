From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netavark: enable structuredAttrs
Date: Fri, 27 Nov 2026 23:53:46 +0000
Message-ID: <594395.patch.424b39b00c2d@nixpkgs.nixlore.dev>
In-Reply-To: <594395@nixpkgs.nixlore.dev>
References: <594395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594395/commits/424b39b00c2d6a49c9abdc8ff8d1d7af43b963c9
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netavark/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/netavark/package.nix b/pkgs/by-name/ne/netavark/package.nix
index faae55936673..f8de590f63f9 100644
--- a/pkgs/by-name/ne/netavark/package.nix
+++ b/pkgs/by-name/ne/netavark/package.nix
@@ -13,6 +13,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "netavark";
   version = "2.1.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "containers";
     repo = "netavark";
