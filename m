From: "Edward" <9159652+winterec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] edukai: use hash rather than sha256
Date: Fri, 10 Apr 2026 07:00:24 +0000
Message-ID: <508543.patch.cda37cbc2018@nixpkgs.nixlore.dev>
In-Reply-To: <508543@nixpkgs.nixlore.dev>
References: <508543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508543/commits/cda37cbc201887589d1c639189b5752ab428d19e
X-GitHub-Login: winterec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yueh-Shun Li <shamrocklee@posteo.net>
---
 pkgs/by-name/ed/edukai/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ed/edukai/package.nix b/pkgs/by-name/ed/edukai/package.nix
index 371f3f4d4970..87f7cdbd615b 100644
--- a/pkgs/by-name/ed/edukai/package.nix
+++ b/pkgs/by-name/ed/edukai/package.nix
@@ -11,7 +11,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   src = fetchzip {
     url = "https://language.moe.gov.tw/001/Upload/Files/site_content/M0001/edukai-${finalAttrs.version}.zip";
-    sha256 = "sha256-B4TwTPX1dsq6rB4YunY6q2yx2OJhNhmn3an/dJwDPJc=";
+    hash = "sha256-B4TwTPX1dsq6rB4YunY6q2yx2OJhNhmn3an/dJwDPJc=";
   };
 
   nativeBuildInputs = [ installFonts ];
