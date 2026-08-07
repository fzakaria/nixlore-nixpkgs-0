From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] curlFull: include c-ares support
Date: Fri, 07 Aug 2026 19:33:48 +0000
Message-ID: <550289.patch.0ff4182b2932@nixpkgs.nixlore.dev>
In-Reply-To: <550289@nixpkgs.nixlore.dev>
References: <550289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550289/commits/0ff4182b29320d149e6e49cfc65afa7a9bd34987
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curlFull/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cu/curlFull/package.nix b/pkgs/by-name/cu/curlFull/package.nix
index f2d8dcb8f7b9..5aa1ebb26154 100644
--- a/pkgs/by-name/cu/curlFull/package.nix
+++ b/pkgs/by-name/cu/curlFull/package.nix
@@ -5,6 +5,7 @@
 
 curl.override (
   {
+    c-aresSupport = true;
     ldapSupport = true;
     gsaslSupport = true;
     rtmpSupport = true;
