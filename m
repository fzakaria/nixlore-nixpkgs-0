From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotests: 1.9.0 -> 1.10.0
Date: Thu, 26 Nov 2026 07:44:07 +0000
Message-ID: <593477.patch.2251098996b4@nixpkgs.nixlore.dev>
In-Reply-To: <593477@nixpkgs.nixlore.dev>
References: <593477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593477/commits/2251098996b4bf164dac641fd34ee610e819594f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotests/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gotests/package.nix b/pkgs/by-name/go/gotests/package.nix
index a27a7f521594..3032fb9516e4 100644
--- a/pkgs/by-name/go/gotests/package.nix
+++ b/pkgs/by-name/go/gotests/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gotests";
-  version = "1.9.0";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "cweill";
     repo = "gotests";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-lx8gbVm4s4kmm252khoSukrlj5USQS+StGuJ+419QZw=";
+    sha256 = "sha256-S7/m+D2jpKQHh07Xdq/0itccGHGNZQr2O1aWpaXCw/Y=";
   };
 
-  vendorHash = "sha256-/dP8uA1yWBrtmFNHUvcicPhA2qr5R2v1uSwYi+ciypg=";
+  vendorHash = "sha256-eflitwlIWcyR6vBna3YjHpeNjGMbFJJjXpk9NXuR2+I=";
 
   # tests are broken in nix environment
   doCheck = false;
