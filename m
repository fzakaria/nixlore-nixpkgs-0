From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lix: add tyceherrman as maintainer
Date: Wed, 02 Sep 2026 15:47:32 +0000
Message-ID: <559191.patch.6cf20e6351ed@nixpkgs.nixlore.dev>
In-Reply-To: <559191@nixpkgs.nixlore.dev>
References: <559191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559191/commits/6cf20e6351ed57da89d7e8902ca47151d000be96
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-5.6-sol)
---
 pkgs/tools/package-management/lix/common-lix.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index 2c22bdbd0272..c5782b122c6a 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -527,6 +527,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://lix.systems";
     license = lib.licenses.lgpl21Plus;
     teams = [ lib.teams.lix ];
+    maintainers = [ lib.maintainers.tyceherrman ];
     platforms = lib.platforms.unix;
     outputsToInstall = [ "out" ] ++ lib.optional enableDocumentation "man";
     mainProgram = "nix";
