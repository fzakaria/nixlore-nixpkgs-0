From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] node-red: correct changelog link
Date: Sat, 07 Mar 2026 20:58:12 +0000
Message-ID: <497694.patch.7ad5b4a1d19e@nixpkgs.nixlore.dev>
In-Reply-To: <497694@nixpkgs.nixlore.dev>
References: <497694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497694/commits/7ad5b4a1d19e7ad6f4ac37758a81e14c3f20aafc
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/node-red/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/node-red/package.nix b/pkgs/by-name/no/node-red/package.nix
index ca1dc0fc0b24..53b53a42fced 100644
--- a/pkgs/by-name/no/node-red/package.nix
+++ b/pkgs/by-name/no/node-red/package.nix
@@ -42,7 +42,7 @@ buildNpmPackage rec {
   };
 
   meta = {
-    changelog = "https://github.com/node-red/node-red/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/node-red/node-red/blob/${src.tag}/CHANGELOG.md";
     description = "Low-code programming for event-driven applications";
     homepage = "https://nodered.org/";
     license = lib.licenses.asl20;
