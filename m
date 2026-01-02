From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrs: fix compilation with gcc15
Date: Fri, 02 Jan 2026 06:14:43 +0000
Message-ID: <476136.c3704560956@nixpkgs.nixlore.dev>
In-Reply-To: <476136@nixpkgs.nixlore.dev>
References: <476136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476136#issuecomment-3704560956
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, upgrade to lrs 7.3a, but I am unsure whether it is a stable version:

```diff
diff --git a/pkgs/by-name/lr/lrs/package.nix b/pkgs/by-name/lr/lrs/package.nix
index 51f51296f9f5..2b6062a8cfb8 100644
--- a/pkgs/by-name/lr/lrs/package.nix
+++ b/pkgs/by-name/lr/lrs/package.nix
@@ -7,11 +7,11 @@

 stdenv.mkDerivation {
   pname = "lrs";
-  version = "7.3";
+  version = "7.3a";

   src = fetchurl {
-    url = "http://cgm.cs.mcgill.ca/~avis/C/lrslib/archive/lrslib-073.tar.gz";
-    sha256 = "sha256-xJpOvYVhg0c9HVpieF/N/hBX1dZx1LlvOhJQ6xr+ToM=";
+    url = "http://cgm.cs.mcgill.ca/~avis/C/lrslib/archive/lrslib-073a.tar.gz";
+    sha256 = "sha256-f7Fq1cK3OA743q7L+vU1me7wdP0iUBKqQxt27gve1qY=";
   };

   buildInputs = [ gmp ];
```
