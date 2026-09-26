From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] rnm: fix homepage
Date: Sat, 26 Sep 2026 10:20:45 +0000
Message-ID: <567133.patch.12ae23e533cc@nixpkgs.nixlore.dev>
In-Reply-To: <567133@nixpkgs.nixlore.dev>
References: <567133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567133/commits/12ae23e533cc591c7a0c24eec2561399c64754be
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rn/rnm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rn/rnm/package.nix b/pkgs/by-name/rn/rnm/package.nix
index 23f69f186ba8..b8dcd5b7457d 100644
--- a/pkgs/by-name/rn/rnm/package.nix
+++ b/pkgs/by-name/rn/rnm/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    homepage = "https://neurobin.org/projects/softwares/unix/rnm/";
+    homepage = "https://github.com/neurobin/rnm";
     description = "Bulk rename utility";
     changelog = "https://github.com/neurobin/rnm/blob/${finalAttrs.version}/ChangeLog";
     platforms = lib.platforms.all;
