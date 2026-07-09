From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.accelerate: enable __structuredAttrs
Date: Thu, 09 Jul 2026 22:13:51 +0000
Message-ID: <540127.patch.f6c38a25a1f7@nixpkgs.nixlore.dev>
In-Reply-To: <540127@nixpkgs.nixlore.dev>
References: <540127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540127/commits/f6c38a25a1f703bf371c2fe204e6e0c518bbbcbb
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/accelerate/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
index b9505bc00342..d6e24952d433 100644
--- a/pkgs/development/python-modules/accelerate/default.nix
+++ b/pkgs/development/python-modules/accelerate/default.nix
@@ -33,6 +33,7 @@ buildPythonPackage (finalAttrs: {
   pname = "accelerate";
   version = "1.13.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
