From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] artalk: 2.10.0 -> 2.10.1
Date: Mon, 26 Oct 2026 04:29:11 +0000
Message-ID: <579078.patch.c6a8af0356ba@nixpkgs.nixlore.dev>
In-Reply-To: <579078@nixpkgs.nixlore.dev>
References: <579078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579078/commits/c6a8af0356ba41b0a298c160fd2c0f4ac526ca9c
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/artalk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/artalk/package.nix b/pkgs/by-name/ar/artalk/package.nix
index faed451e3bc2..e9002751d97a 100644
--- a/pkgs/by-name/ar/artalk/package.nix
+++ b/pkgs/by-name/ar/artalk/package.nix
@@ -12,13 +12,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "artalk";
-  version = "2.10.0";
+  version = "2.10.1";
 
   src = fetchFromGitHub {
     owner = "ArtalkJS";
     repo = "artalk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gtWnXRDGFjpw9W1ze6fBn/WXMQStqeyQpQHTr3wu5AU=";
+    hash = "sha256-4usppJGMfKRChSfDcXgouXtHiwaO+xNwyt9aIvpRjN4=";
   };
 
   vendorHash = "sha256-xSIkJKlWGbdBlez7jPaoeHuYbyO+2237sZ/yxjUcHf8=";
