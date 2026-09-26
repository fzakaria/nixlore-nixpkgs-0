From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] mrsh: fix homepage
Date: Sat, 26 Sep 2026 10:22:08 +0000
Message-ID: <567134.patch.b8442e5a70d2@nixpkgs.nixlore.dev>
In-Reply-To: <567134@nixpkgs.nixlore.dev>
References: <567134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567134/commits/b8442e5a70d22840f2a0cf89307e9a4b2715d609
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mr/mrsh/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mr/mrsh/package.nix b/pkgs/by-name/mr/mrsh/package.nix
index a9a8a1ef3221..f5bc8518f5c8 100644
--- a/pkgs/by-name/mr/mrsh/package.nix
+++ b/pkgs/by-name/mr/mrsh/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Minimal POSIX shell";
     mainProgram = "mrsh";
-    homepage = "https://mrsh.sh";
+    homepage = "https://github.com/emersion/mrsh";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ matthiasbeyer ];
     platforms = lib.platforms.unix;
