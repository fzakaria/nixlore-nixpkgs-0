From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdigidoc: add myself as maintainer
Date: Sun, 03 Aug 2025 20:02:43 +0000
Message-ID: <430736.patch.bd2b8cc4a17b@nixpkgs.nixlore.dev>
In-Reply-To: <430736@nixpkgs.nixlore.dev>
References: <430736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430736/commits/bd2b8cc4a17b82497ef835405ea94ccb21f153db
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to get notifications for bumps of this, considering it's used
in qdigidoc, a package I maintain.
---
 pkgs/by-name/li/libdigidocpp/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libdigidocpp/package.nix b/pkgs/by-name/li/libdigidocpp/package.nix
index c48e82aff3ad..c0cffc352d11 100644
--- a/pkgs/by-name/li/libdigidocpp/package.nix
+++ b/pkgs/by-name/li/libdigidocpp/package.nix
@@ -72,6 +72,9 @@ stdenv.mkDerivation rec {
     homepage = "https://www.id.ee/";
     license = licenses.lgpl21Plus;
     platforms = platforms.linux;
-    maintainers = [ maintainers.jagajaga ];
+    maintainers = [
+      maintainers.flokli
+      maintainers.jagajaga
+    ];
   };
 }
