From: "RTUnreal" <unreal@rtinf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certbot-full: passthrough meta
Date: Wed, 07 Oct 2026 16:19:35 +0000
Message-ID: <571398.patch.4e5c92eb9b9b@nixpkgs.nixlore.dev>
In-Reply-To: <571398@nixpkgs.nixlore.dev>
References: <571398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571398/commits/4e5c92eb9b9b0fe411c92456d33faf9a8f788208
X-GitHub-Login: RTUnreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/certbot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/certbot/default.nix b/pkgs/development/python-modules/certbot/default.nix
index 8895a3ca2c9f..45516eac8c82 100644
--- a/pkgs/development/python-modules/certbot/default.nix
+++ b/pkgs/development/python-modules/certbot/default.nix
@@ -89,7 +89,7 @@ buildPythonPackage (finalAttrs: {
     in
     runCommand "certbot-with-plugins-${finalAttrs.version}"
       {
-        inherit (finalAttrs) pname version;
+        inherit (finalAttrs) pname version meta;
       }
       ''
         mkdir -p $out/bin
