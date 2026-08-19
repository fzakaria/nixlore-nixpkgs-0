From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] graphinder: add pkg-resources-backport
Date: Wed, 19 Aug 2026 10:14:50 +0000
Message-ID: <554240.patch.3e14a7444795@nixpkgs.nixlore.dev>
In-Reply-To: <554240@nixpkgs.nixlore.dev>
References: <554240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554240/commits/3e14a7444795841ed1cfabe7f498531e591be40f
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphinder/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gr/graphinder/package.nix b/pkgs/by-name/gr/graphinder/package.nix
index f9ff1d017540..a7330c22ffb9 100644
--- a/pkgs/by-name/gr/graphinder/package.nix
+++ b/pkgs/by-name/gr/graphinder/package.nix
@@ -21,6 +21,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   dependencies = with python3.pkgs; [
     aiohttp
     beautifulsoup4
+    pkg-resources-backport
     requests
     setuptools
   ];
