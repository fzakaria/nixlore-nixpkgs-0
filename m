From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hecate: fix version
Date: Sun, 26 Jul 2026 00:47:28 +0000
Message-ID: <545807.patch.476a18394d07@nixpkgs.nixlore.dev>
In-Reply-To: <545807@nixpkgs.nixlore.dev>
References: <545807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545807/commits/476a18394d071d9f7dc3446fc42e671fbc2110e3
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hecate/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/hecate/package.nix b/pkgs/by-name/he/hecate/package.nix
index d4c37415ed26..4f7f7e09045f 100644
--- a/pkgs/by-name/he/hecate/package.nix
+++ b/pkgs/by-name/he/hecate/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "hecate";
-  version = "unstable-2022-05-03";
+  version = "0.0.1-unstable-2022-05-02";
 
   src = fetchFromGitHub {
     owner = "evanmiller";
