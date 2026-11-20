From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dashy-ui: 4.9.16 -> 4.9.19
Date: Fri, 20 Nov 2026 07:35:27 +0000
Message-ID: <590756.patch.fd8d5974b175@nixpkgs.nixlore.dev>
In-Reply-To: <590756@nixpkgs.nixlore.dev>
References: <590756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590756/commits/fd8d5974b175b2606aaa0f420731f3cea0967daa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dashy-ui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/dashy-ui/package.nix b/pkgs/by-name/da/dashy-ui/package.nix
index 5998c40742f1..ecb8d6b3ea05 100644
--- a/pkgs/by-name/da/dashy-ui/package.nix
+++ b/pkgs/by-name/da/dashy-ui/package.nix
@@ -17,16 +17,16 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "dashy-ui";
-  version = "4.9.16";
+  version = "4.9.19";
   src = fetchFromGitHub {
     owner = "lissy93";
     repo = "dashy";
     tag = finalAttrs.version;
-    hash = "sha256-zEALkMEzbOd5gv4X4qYE6gXHKa+2FQ0sjwwrMdoKK74=";
+    hash = "sha256-2bKtOw2zw57mVwtbfThVXFEpJd9nssOuzjLTCv+J6Gg=";
   };
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-YDjyUtdHVTIH+oMkTFiSOiTZ8l5u/kMyuLxFF532DX0=";
+    hash = "sha256-tEk0nvNhcCwTg2Mw1mZ/Q6r40Gj+nJt4r6qVui2XsnM=";
   };
 
   passthru = {
