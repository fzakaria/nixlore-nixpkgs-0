From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mueval: add license to wrapper
Date: Fri, 11 Sep 2026 04:33:08 +0000
Message-ID: <562134.patch.a11865065dfb@nixpkgs.nixlore.dev>
In-Reply-To: <562134@nixpkgs.nixlore.dev>
References: <562134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562134/commits/a11865065dfbeab47a5a3456b3c8541018e762ec
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mueval/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/mueval/package.nix b/pkgs/by-name/mu/mueval/package.nix
index 66bcfb1b9c46..9245a2670fa1 100644
--- a/pkgs/by-name/mu/mueval/package.nix
+++ b/pkgs/by-name/mu/mueval/package.nix
@@ -38,5 +38,8 @@ stdenv.mkDerivation {
   '';
 
   passthru = { inherit defaultPkgs; };
-  meta.mainProgram = "mueval";
+  meta = {
+    mainProgram = "mueval";
+    inherit (haskellPackages.mueval.meta) license;
+  };
 }
