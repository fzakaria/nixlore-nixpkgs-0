From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m2libc: fix version; enable strictDeps, structuredAttrs
Date: Sat, 26 Sep 2026 21:58:15 +0000
Message-ID: <567255.patch.066bb02361e5@nixpkgs.nixlore.dev>
In-Reply-To: <567255@nixpkgs.nixlore.dev>
References: <567255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567255/commits/066bb02361e58af2ef73be416e37b2dc282e9916
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/m2/m2libc/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/m2/m2libc/package.nix b/pkgs/by-name/m2/m2libc/package.nix
index 4ac241fbb73a..00c0aafc5771 100644
--- a/pkgs/by-name/m2/m2libc/package.nix
+++ b/pkgs/by-name/m2/m2libc/package.nix
@@ -7,7 +7,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "m2libc";
-  version = "unstable-2023-05-22";
+  version = "0.2.1-unstable-2023-05-22";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "oriansj";
