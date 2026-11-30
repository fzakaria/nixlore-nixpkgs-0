From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supercronic: 0.2.51 -> 0.2.52
Date: Mon, 30 Nov 2026 19:44:01 +0000
Message-ID: <595757.patch.812cdf83f48d@nixpkgs.nixlore.dev>
In-Reply-To: <595757@nixpkgs.nixlore.dev>
References: <595757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595757/commits/812cdf83f48d2d912117e265e5b3782682d8c936
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supercronic/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/supercronic/package.nix b/pkgs/by-name/su/supercronic/package.nix
index 5d0f3169579a..30c19dc030e6 100644
--- a/pkgs/by-name/su/supercronic/package.nix
+++ b/pkgs/by-name/su/supercronic/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "supercronic";
-  version = "0.2.51";
+  version = "0.2.52";
 
   src = fetchFromGitHub {
     owner = "aptible";
     repo = "supercronic";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-rATw4QOp39jV6w1djEohQB4s7oMCQJQrtPIB+agdRpE=";
+    hash = "sha256-RunyBlV8C74q8OweM7p80+fiH5mVANOH5c6NqIvKOPA=";
   };
 
-  vendorHash = "sha256-F5g4mfafu2Vb93R2e2uxOYArVu/AAbHM7B3ZqdRvnPs=";
+  vendorHash = "sha256-xdLf55nUxv0Y/zpSj6+b9cvS6OUdwVgQrs0/lDxeoaY=";
 
   excludedPackages = [ "cronexpr/cronexpr" ];
 
