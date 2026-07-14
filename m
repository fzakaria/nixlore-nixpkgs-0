From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zenmonitor: use hash instead of sha256
Date: Tue, 14 Jul 2026 15:56:15 +0000
Message-ID: <541850.patch.db6d4b8ac10e@nixpkgs.nixlore.dev>
In-Reply-To: <541850@nixpkgs.nixlore.dev>
References: <541850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541850/commits/db6d4b8ac10eb3c06bb7910c8d4253f88fd40fec
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenmonitor/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zenmonitor/package.nix b/pkgs/by-name/ze/zenmonitor/package.nix
index e2b9f6ed5f2d..ced91534b2f5 100644
--- a/pkgs/by-name/ze/zenmonitor/package.nix
+++ b/pkgs/by-name/ze/zenmonitor/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation {
     owner = "detiam";
     repo = "zenmonitor3";
     rev = "1e1ceec7353dc418578fe8ae56536bfee6adeca3";
-    sha256 = "sha256-q5BeLu0A2XJkJL8ptN4hj/iLhQmpb16QEhOuIhNzVaI=";
+    hash = "sha256-q5BeLu0A2XJkJL8ptN4hj/iLhQmpb16QEhOuIhNzVaI=";
   };
 
   buildInputs = [ gtk3 ];
