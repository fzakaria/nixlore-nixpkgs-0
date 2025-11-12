From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubecm: 0.33.1 -> 0.33.2
Date: Wed, 12 Nov 2025 08:10:03 +0000
Message-ID: <460879.patch.a6bd1bd9b601@nixpkgs.nixlore.dev>
In-Reply-To: <460879@nixpkgs.nixlore.dev>
References: <460879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460879/commits/a6bd1bd9b601d0f08a5b06715e3c61f2336c99d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubecm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ku/kubecm/package.nix b/pkgs/by-name/ku/kubecm/package.nix
index d6c4f51e109d..330bb7bbc00a 100644
--- a/pkgs/by-name/ku/kubecm/package.nix
+++ b/pkgs/by-name/ku/kubecm/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule rec {
   pname = "kubecm";
-  version = "0.33.1";
+  version = "0.33.2";
 
   src = fetchFromGitHub {
     owner = "sunny0826";
     repo = "kubecm";
     rev = "v${version}";
-    hash = "sha256-ooVKXFFrDKrxbmR3MJvu2KJQ2PW3zzJ7Qm8ck9Fje8A=";
+    hash = "sha256-A5HEs2Kud/S7a/74Si/ayuiDIod9+WFBBvBRQgFwD0o=";
   };
 
   vendorHash = "sha256-HKHUN3vOhNl46T06pMUZIjcZMxDw/gkeimbs7kdmtdI=";
