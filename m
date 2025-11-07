From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asciidoctorj: 3.0.0 -> 3.0.1
Date: Fri, 07 Nov 2025 01:39:04 +0000
Message-ID: <459327.patch.d4e78c836934@nixpkgs.nixlore.dev>
In-Reply-To: <459327@nixpkgs.nixlore.dev>
References: <459327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459327/commits/d4e78c8369342c708e81d21134b23b5d387f14b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asciidoctorj/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/asciidoctorj/package.nix b/pkgs/by-name/as/asciidoctorj/package.nix
index bf3fb5d67603..71c270ba314e 100644
--- a/pkgs/by-name/as/asciidoctorj/package.nix
+++ b/pkgs/by-name/as/asciidoctorj/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "asciidoctorj";
-  version = "3.0.0";
+  version = "3.0.1";
 
   src = fetchzip {
     url = "mirror://maven/org/asciidoctor/asciidoctorj/${finalAttrs.version}/asciidoctorj-${finalAttrs.version}-bin.zip";
-    hash = "sha256-F4tmpdNS0PIoLpqV9gifJf2iQ/kX+cp3EssRyhzyOUw=";
+    hash = "sha256-LzmROgzHnUZaK6uKxMUoM9/3q1wmBDlU0THfOOdUgcY=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
