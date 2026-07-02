From: "Lee Bousfield" <ljbousfield@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] hyprcursor: Enable separateDebugInfo
Date: Thu, 02 Jul 2026 16:18:06 +0000
Message-ID: <537866.patch.05f71f7de4f4@nixpkgs.nixlore.dev>
In-Reply-To: <537866@nixpkgs.nixlore.dev>
References: <537866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537866/commits/05f71f7de4f48871f3845733a8d558fe08fe6805
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprcursor/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/hy/hyprcursor/package.nix b/pkgs/by-name/hy/hyprcursor/package.nix
index a0dca3c3415b..e5d88a861a59 100644
--- a/pkgs/by-name/hy/hyprcursor/package.nix
+++ b/pkgs/by-name/hy/hyprcursor/package.nix
@@ -43,6 +43,9 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
     "lib"
   ];
 
+  cmakeBuildType = "RelWithDebInfo";
+  separateDebugInfo = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
