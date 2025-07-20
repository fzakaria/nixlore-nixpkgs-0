From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cider-2: add amadejkastelic to maintainers
Date: Sun, 20 Jul 2025 20:11:16 +0000
Message-ID: <427005.patch.ff992e88d624@nixpkgs.nixlore.dev>
In-Reply-To: <427005@nixpkgs.nixlore.dev>
References: <427005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427005/commits/ff992e88d6248e68b3a1617b609dd65802321a21
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cider-2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
index 86483dad20dc..f800829c9f83 100644
--- a/pkgs/by-name/ci/cider-2/package.nix
+++ b/pkgs/by-name/ci/cider-2/package.nix
@@ -74,6 +74,7 @@ stdenv.mkDerivation rec {
     license = lib.licenses.unfree;
     mainProgram = "cider-2";
     maintainers = with lib.maintainers; [
+      amadejkastelic
       itsvic-dev
       l0r3v
     ];
