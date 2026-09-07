From: "Che-0129" <yuto8664@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syshud: 0-unstable-2026-05-28 -> 0-unstable-2026-09-06
Date: Mon, 07 Sep 2026 09:12:06 +0000
Message-ID: <560815.patch.7d0909dfb0ae@nixpkgs.nixlore.dev>
In-Reply-To: <560815@nixpkgs.nixlore.dev>
References: <560815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560815/commits/7d0909dfb0aec3c56048778c193551d357dc5a38
X-GitHub-Login: Che-0129
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syshud/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/syshud/package.nix b/pkgs/by-name/sy/syshud/package.nix
index 270ea691bc23..fe217673832f 100644
--- a/pkgs/by-name/sy/syshud/package.nix
+++ b/pkgs/by-name/sy/syshud/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "syshud";
-  version = "0-unstable-2026-05-28";
+  version = "0-unstable-2026-09-06";
 
   src = fetchFromGitHub {
     owner = "System64fumo";
     repo = "syshud";
-    rev = "4d0c4775fe38a14bd68fc654f8cc4ad624eed92a";
-    hash = "sha256-3DqBg3RUaEJCG5o/pt2B/+m/8X+Ifu9uHLJpjzLo9t8=";
+    rev = "f97c3314e7db340788d305907ca903aaaa9ded2f";
+    hash = "sha256-0ZfLuSKVe0q3KrdI+MOrBqGb9Bx+odc3D0f1xhP180o=";
   };
 
   postPatch = ''
