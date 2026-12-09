From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hockeypuck-web: fix alias
Date: Wed, 09 Dec 2026 08:54:12 +0000
Message-ID: <599749.patch.36140df24e7f@nixpkgs.nixlore.dev>
In-Reply-To: <599749@nixpkgs.nixlore.dev>
References: <599749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599749/commits/36140df24e7f45d22d14d40c0847fb35f4b4cdc0
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/top-level/aliases.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 542e7cfe2974..9a544166b874 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1275,7 +1275,7 @@ mapAliases {
   hiraeth = throw "hiraeth has been removed due to being unmaintained upstream";
   hister = warnAlias "'hister' has been renamed to 'nogon'" nogon; # Added 2026-11-25
   hobbes = throw "hobbes has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-20
-  hockeypuck-web = warnAlias "'hockeypuck-web' has been renamed to 'hockeypuck.web'"; # Added 2026-11-27
+  hockeypuck-web = warnAlias "'hockeypuck-web' has been renamed to 'hockeypuck.web'" hockeypuck.web; # Added 2026-11-27
   honk = throw "'honk' has been removed due to lack of maintenance upstream, and repository is now no longer existing"; # Added 2026-04-16
   hop = throw "'hop' has been removed due to lack of maintenance"; # Added 2025-11-08
   hors = throw "'hors' has been removed due to being unmaintained upstream"; # Added 2026-05-04
