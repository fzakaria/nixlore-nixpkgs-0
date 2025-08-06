From: "Merlin Humml" <merlin@macbookpro.lan>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apache-jena: widened linux to unix compatability
Date: Wed, 06 Aug 2025 08:11:25 +0000
Message-ID: <431390.patch.dbb02214c92e@nixpkgs.nixlore.dev>
In-Reply-To: <431390@nixpkgs.nixlore.dev>
References: <431390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431390/commits/dbb02214c92e61783940e3de2dd2ad76d9466d0c
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tools are all sh scripts around Java executables so they work on
all unix based systems with a JRE
---
 pkgs/servers/nosql/apache-jena/binary.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nosql/apache-jena/binary.nix b/pkgs/servers/nosql/apache-jena/binary.nix
index 43aa42f24dc9..df62ae38885a 100644
--- a/pkgs/servers/nosql/apache-jena/binary.nix
+++ b/pkgs/servers/nosql/apache-jena/binary.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     description = "RDF database";
     license = licenses.asl20;
     maintainers = with maintainers; [ raskin ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     homepage = "https://jena.apache.org";
     downloadPage = "https://archive.apache.org/dist/jena/binaries/";
   };
