From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] molly-brown: fix version; enable strictDeps, structuredAttrs
Date: Sat, 26 Sep 2026 23:43:08 +0000
Message-ID: <567280.patch.a13f675062bf@nixpkgs.nixlore.dev>
In-Reply-To: <567280@nixpkgs.nixlore.dev>
References: <567280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567280/commits/a13f675062bf578253ab232727c1d5f4ed88f52d
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/molly-brown/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/molly-brown/package.nix b/pkgs/by-name/mo/molly-brown/package.nix
index 8d2b349079fa..aeb792cfdac9 100644
--- a/pkgs/by-name/mo/molly-brown/package.nix
+++ b/pkgs/by-name/mo/molly-brown/package.nix
@@ -7,7 +7,10 @@
 
 buildGoModule {
   pname = "molly-brown";
-  version = "unstable-2023-02-10";
+  version = "0-unstable-2023-02-10";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchgit {
     url = "https://tildegit.org/solderpunk/molly-brown.git";
