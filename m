From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wtfutil: 0.51.0 -> 0.51.1
Date: Sun, 29 Nov 2026 22:48:59 +0000
Message-ID: <595267.patch.9401eae808c4@nixpkgs.nixlore.dev>
In-Reply-To: <595267@nixpkgs.nixlore.dev>
References: <595267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595267/commits/9401eae808c488019945eda7b6c0464b700f7710
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wt/wtfutil/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wt/wtfutil/package.nix b/pkgs/by-name/wt/wtfutil/package.nix
index a2ecd2cded5e..d3d8d839a1e5 100644
--- a/pkgs/by-name/wt/wtfutil/package.nix
+++ b/pkgs/by-name/wt/wtfutil/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "wtfutil";
-  version = "0.51.0";
+  version = "0.51.1";
 
   src = fetchFromGitHub {
     owner = "wtfutil";
     repo = "wtf";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-kD3Fw8Qpl0tz8Kix0YDbGc/iM6CqgiGG+rEKjAEB4l0=";
+    sha256 = "sha256-8h8nUtoT0i7mGhBuNxTSKQGW9baaMFIVSVmtBfh9ucE=";
   };
 
-  vendorHash = "sha256-Or1l8Miq3PGwKzG8ZqupePSU/8SH5W6gfOcNrHEzWtA=";
+  vendorHash = "sha256-zlSxXVeXnixUGyUEnX8WPF7NNh1KORe50IhuOi86SdE=";
   proxyVendor = true;
 
   doCheck = false;
