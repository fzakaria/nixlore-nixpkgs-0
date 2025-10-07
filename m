From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enroot: 3.5.0 -> 4.2.1
Date: Tue, 07 Oct 2025 17:05:36 +0000
Message-ID: <449570.patch.0947f85636fa@nixpkgs.nixlore.dev>
In-Reply-To: <449570@nixpkgs.nixlore.dev>
References: <449570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449570/commits/0947f85636faea5cb67450bda429b04eb109c3fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enroot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/enroot/package.nix b/pkgs/by-name/en/enroot/package.nix
index 0cf1e5027bb2..79563e44e51c 100644
--- a/pkgs/by-name/en/enroot/package.nix
+++ b/pkgs/by-name/en/enroot/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "enroot";
-  version = "3.5.0";
+  version = "4.2.1";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "enroot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Sw4kfsb0Gi21At2pU8lt5wIfCih7VZ7Zf9/62xBKKRU=";
+    hash = "sha256-TMfzXmKrhdiUan3kemivlEQ6KqUNGOHtCZVZQP1AcB8=";
     fetchSubmodules = true;
   };
 
