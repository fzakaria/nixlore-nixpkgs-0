From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] gperf: adopt
Date: Thu, 24 Sep 2026 21:16:24 +0000
Message-ID: <566647.patch.0b671c1738e4@nixpkgs.nixlore.dev>
In-Reply-To: <566647@nixpkgs.nixlore.dev>
References: <566647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566647/commits/0b671c1738e4064283db0f63ef3f83ba4a533a47
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
