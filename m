From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] granted: 0.39.0 -> 0.40.0
Date: Wed, 28 Oct 2026 02:34:36 +0000
Message-ID: <579899.patch.d5f6bd7c752f@nixpkgs.nixlore.dev>
In-Reply-To: <579899@nixpkgs.nixlore.dev>
References: <579899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579899/commits/d5f6bd7c752fe11a963bacae63af713fdcc81b01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/granted/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/granted/package.nix b/pkgs/by-name/gr/granted/package.nix
index 8bb3dfc49db5..67fd4b563da2 100644
--- a/pkgs/by-name/gr/granted/package.nix
+++ b/pkgs/by-name/gr/granted/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "granted";
-  version = "0.39.0";
+  version = "0.40.0";
 
   src = fetchFromGitHub {
     owner = "fwdcloudsec";
     repo = "granted";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-/5JP6laC+k+O8GWSl1eo0slqzYzYB86UF3irDX6Z0iQ=";
+    sha256 = "sha256-mirBLZ/ahSOCisbvNI7qO3rEWmk2UycWtSrsrsVm79s=";
   };
 
-  vendorHash = "sha256-L96zj/AEUze/SfuFeK+I1+w2zXcxr5BSW3wGQFbTbJU=";
+  vendorHash = "sha256-QCVjMIaWBwGcceZhU8Qptdd8cWuiSa89puZ1zDg5vKY=";
 
   nativeBuildInputs = [ makeWrapper ];
 
