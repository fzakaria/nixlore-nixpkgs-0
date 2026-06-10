From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] jocalsend: set __structuredAttrs
Date: Wed, 10 Jun 2026 11:10:05 +0000
Message-ID: <530310.patch.3428ea4fb844@nixpkgs.nixlore.dev>
In-Reply-To: <530310@nixpkgs.nixlore.dev>
References: <530310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530310/commits/3428ea4fb8445a74f5b8562e8e1a2d7f1cd96ee9
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jocalsend/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/jo/jocalsend/package.nix b/pkgs/by-name/jo/jocalsend/package.nix
index 11af40e879ca..ad86d22c6a19 100644
--- a/pkgs/by-name/jo/jocalsend/package.nix
+++ b/pkgs/by-name/jo/jocalsend/package.nix
@@ -11,6 +11,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jocalsend";
   version = "1.618033988";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitea {
     domain = "git.kittencollective.com";
     owner = "nebkor";
