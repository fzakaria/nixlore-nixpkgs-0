From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fx: add donationPage
Date: Thu, 03 Dec 2026 17:49:39 +0000
Message-ID: <597142.patch.e920087a1f8d@nixpkgs.nixlore.dev>
In-Reply-To: <597142@nixpkgs.nixlore.dev>
References: <597142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597142/commits/e920087a1f8da11c0e0b652c2782feacc5b93768
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 5675c3df6412d288fbe18a05044adf43eb8d7b34)
---
 pkgs/by-name/fx/fx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fx/fx/package.nix b/pkgs/by-name/fx/fx/package.nix
index 1c3222cdeca6..270016568f7a 100644
--- a/pkgs/by-name/fx/fx/package.nix
+++ b/pkgs/by-name/fx/fx/package.nix
@@ -48,6 +48,7 @@ buildGoModule (finalAttrs: {
   meta = {
     changelog = "https://github.com/antonmedv/fx/releases/tag/${finalAttrs.src.tag}";
     description = "Terminal JSON viewer";
+    donationPage = "https://github.com/sponsors/antonmedv";
     homepage = "https://github.com/antonmedv/fx";
     license = lib.licenses.mit;
     mainProgram = "fx";
