From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] selenium-manager: enable structuredAttrs
Date: Tue, 13 Oct 2026 22:57:10 +0000
Message-ID: <573818.patch.09b79bc6ffe8@nixpkgs.nixlore.dev>
In-Reply-To: <573818@nixpkgs.nixlore.dev>
References: <573818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573818/commits/09b79bc6ffe8bddfe1afa49d614c02af7f1ec8c0
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/selenium-manager/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/se/selenium-manager/package.nix b/pkgs/by-name/se/selenium-manager/package.nix
index 3a2217995c44..917ec5ebd78c 100644
--- a/pkgs/by-name/se/selenium-manager/package.nix
+++ b/pkgs/by-name/se/selenium-manager/package.nix
@@ -8,6 +8,8 @@ rustPlatform.buildRustPackage rec {
   pname = "selenium-manager";
   version = "4.40.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "SeleniumHQ";
     repo = "selenium";
