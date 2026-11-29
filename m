From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tenv: 4.16.4 -> 4.16.9
Date: Sun, 29 Nov 2026 07:15:28 +0000
Message-ID: <594920.patch.b35509aceae1@nixpkgs.nixlore.dev>
In-Reply-To: <594920@nixpkgs.nixlore.dev>
References: <594920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594920/commits/b35509aceae194f67f17f721f9ba4991021700af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tenv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tenv/package.nix b/pkgs/by-name/te/tenv/package.nix
index f13b64f37023..27ec1a08e2bd 100644
--- a/pkgs/by-name/te/tenv/package.nix
+++ b/pkgs/by-name/te/tenv/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "tenv";
-  version = "4.16.4";
+  version = "4.16.9";
 
   src = fetchFromGitHub {
     owner = "tofuutils";
     repo = "tenv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bb0FzcjWnapFEjaQBX5u1Amny6cBDy5sj4Lr02ZbHJA=";
+    hash = "sha256-9ypMB9cCqCpqh/8xd/cp38qyGqaIiCYG+2HKqk94mOI=";
   };
 
   vendorHash = "sha256-HRBkamzY1SPC/Wz+z2aXzwOwniWE90PbIH2GRee3Y3I=";
