From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssh-to-pgp: 1.1.6 -> 1.1.7
Date: Thu, 03 Dec 2026 15:40:56 +0000
Message-ID: <597091.patch.46c065ed444e@nixpkgs.nixlore.dev>
In-Reply-To: <597091@nixpkgs.nixlore.dev>
References: <597091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597091/commits/46c065ed444e91933ddf7164be869e5cbce9ec73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssh-to-pgp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ss/ssh-to-pgp/package.nix b/pkgs/by-name/ss/ssh-to-pgp/package.nix
index 581b55abdcb2..67657e655bf4 100644
--- a/pkgs/by-name/ss/ssh-to-pgp/package.nix
+++ b/pkgs/by-name/ss/ssh-to-pgp/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ssh-to-pgp";
-  version = "1.1.6";
+  version = "1.1.7";
 
   src = fetchFromGitHub {
     owner = "Mic92";
     repo = "ssh-to-pgp";
     rev = finalAttrs.version;
-    sha256 = "sha256-h1/KWkbHpROkMRJ3pMN42/9+thlfY8BtWoOvqt7rxII=";
+    sha256 = "sha256-qdwvklrl4YFItW7j8o/2Y3oNau5hesSEKS60ag7j2aw=";
   };
 
-  vendorHash = "sha256-2FKOonSdsAQPYttABW5xBkmXraqbTRc8ck882fmtlcI=";
+  vendorHash = "sha256-e+ZYiMMmUPIrjr8nTHPZ68dgm/TEffDPv+c3acsoxH4=";
 
   nativeCheckInputs = [ gnupg ];
   checkPhase = ''
