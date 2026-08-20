From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rgrc: enable __structuredAttrs
Date: Thu, 20 Aug 2026 02:53:07 +0000
Message-ID: <554569.patch.2a327aa4b691@nixpkgs.nixlore.dev>
In-Reply-To: <554569@nixpkgs.nixlore.dev>
References: <554569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554569/commits/2a327aa4b69136f1b8fc39578fc11660d765f21d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/rg/rgrc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/rg/rgrc/package.nix b/pkgs/by-name/rg/rgrc/package.nix
index f09005f302d0..9ecafdb617af 100644
--- a/pkgs/by-name/rg/rgrc/package.nix
+++ b/pkgs/by-name/rg/rgrc/package.nix
@@ -12,6 +12,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rgrc";
   version = "0.6.20";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "lazywalker";
     repo = "rgrc";
