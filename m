From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuget-to-json: set pname, version
Date: Fri, 05 Jun 2026 08:57:36 +0000
Message-ID: <528298.patch.3c8a2672a563@nixpkgs.nixlore.dev>
In-Reply-To: <528298@nixpkgs.nixlore.dev>
References: <528298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528298/commits/3c8a2672a563fc263093875d44a79c23092641e0
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/nu/nuget-to-json/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/nuget-to-json/package.nix b/pkgs/by-name/nu/nuget-to-json/package.nix
index 7691a503dcb9..24a3fa8a68a0 100644
--- a/pkgs/by-name/nu/nuget-to-json/package.nix
+++ b/pkgs/by-name/nu/nuget-to-json/package.nix
@@ -13,7 +13,8 @@
 }:
 
 replaceVarsWith {
-  name = "nuget-to-json";
+  pname = "nuget-to-json";
+  version = lib.trivial.release;
   dir = "bin";
 
   src = ./nuget-to-json.sh;
