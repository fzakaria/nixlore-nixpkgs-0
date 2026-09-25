From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] gperf: adopt
Date: Fri, 25 Sep 2026 18:06:25 +0000
Message-ID: <566920.patch.8711b6818409@nixpkgs.nixlore.dev>
In-Reply-To: <566920@nixpkgs.nixlore.dev>
References: <566920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566920/commits/8711b68184099c427b70e5f08fbac480360b7c0f
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0b671c1738e4064283db0f63ef3f83ba4a533a47)
---
 pkgs/by-name/gp/gperf/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gp/gperf/package.nix b/pkgs/by-name/gp/gperf/package.nix
index c577035541c9..debd4c1caf14 100644
--- a/pkgs/by-name/gp/gperf/package.nix
+++ b/pkgs/by-name/gp/gperf/package.nix
@@ -37,5 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.gnu.org/software/gperf/";
     platforms = lib.platforms.unix;
     mainProgram = "gperf";
+    maintainers = with lib.maintainers; [ coolcuber ];
   };
 })
