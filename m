From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.webexteamssdk: fix hash
Date: Sat, 07 Nov 2026 23:14:54 +0000
Message-ID: <584737.patch.5b560053323f@nixpkgs.nixlore.dev>
In-Reply-To: <584737@nixpkgs.nixlore.dev>
References: <584737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584737/commits/5b560053323fbaad9b1d9c023d83a63b8045ccf7
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/webexteamssdk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/webexteamssdk/default.nix b/pkgs/development/python-modules/webexteamssdk/default.nix
index 8c44a710322e..b09c21871f3c 100644
--- a/pkgs/development/python-modules/webexteamssdk/default.nix
+++ b/pkgs/development/python-modules/webexteamssdk/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "WebexCommunity";
     repo = "WebexPythonSDK";
     tag = "v${version}";
-    hash = "sha256-xlkmXl4tVm48drXmkUijv9GNXzJcDnfSKbOMciPIRRo=";
+    hash = "sha256-BKdeN53sADwBWy+pxdEP3kThj/GPrGoOpLANQw3/Q9Y=";
   };
 
   # opsdroid still depends on webexteamssdk but package was renamed
