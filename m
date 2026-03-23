From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/64] fixjson: remove me from maintainers
Date: Mon, 23 Mar 2026 19:33:11 +0000
Message-ID: <502781.patch.4d1fd4a9e3ec@nixpkgs.nixlore.dev>
In-Reply-To: <502781@nixpkgs.nixlore.dev>
References: <502781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502781/commits/4d1fd4a9e3ece1ed3cecbc4e78e2020c567e862d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fixjson/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fixjson/package.nix b/pkgs/by-name/fi/fixjson/package.nix
index 5b95ac6a8e6a..4b74fe3772dd 100644
--- a/pkgs/by-name/fi/fixjson/package.nix
+++ b/pkgs/by-name/fi/fixjson/package.nix
@@ -26,6 +26,6 @@ buildNpmPackage {
     homepage = "https://github.com/rhysd/fixjson";
     license = lib.licenses.mit;
     mainProgram = "fixjson";
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 }
