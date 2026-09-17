From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] searxng: add rnhmjoj as maintainer
Date: Thu, 17 Sep 2026 14:44:15 +0000
Message-ID: <564242.patch.ec8c4c46169e@nixpkgs.nixlore.dev>
In-Reply-To: <564242@nixpkgs.nixlore.dev>
References: <564242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564242/commits/ec8c4c46169e2a8d87569e885a053151fe6aacbe
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/searxng/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index b2b18b5dd05a..7f2dd08a9c37 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -115,6 +115,7 @@ python.pkgs.buildPythonPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       SuperSandro2000
       _999eagle
+      rnhmjoj
     ];
   };
 })
