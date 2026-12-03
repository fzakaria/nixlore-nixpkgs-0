From: "Kris Taileer" <191796700+Kris-Taileer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] unpaxer: enable structured attributes
Date: Thu, 03 Dec 2026 22:18:12 +0000
Message-ID: <597232.patch.3741a7da9479@nixpkgs.nixlore.dev>
In-Reply-To: <597232@nixpkgs.nixlore.dev>
References: <597232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597232/commits/3741a7da947934e86a85ceba8245d3c890a2623d
X-GitHub-Login: Kris-Taileer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/un/unpaxer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/un/unpaxer/package.nix b/pkgs/by-name/un/unpaxer/package.nix
index 11982412edef..00f53e74cfa9 100644
--- a/pkgs/by-name/un/unpaxer/package.nix
+++ b/pkgs/by-name/un/unpaxer/package.nix
@@ -13,6 +13,7 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "unpaxer";
   version = "0.3.1";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Kris-Taileer";
