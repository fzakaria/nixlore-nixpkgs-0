From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mopac: set meta.mainProgram
Date: Sun, 11 Oct 2026 19:05:11 +0000
Message-ID: <572922.patch.1fc6bcbb998b@nixpkgs.nixlore.dev>
In-Reply-To: <572922@nixpkgs.nixlore.dev>
References: <572922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572922/commits/1fc6bcbb998b2a85249cff6f57c57586e37f384a
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mopac/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mo/mopac/package.nix b/pkgs/by-name/mo/mopac/package.nix
index 84f2afc4a342..d1144e452049 100644
--- a/pkgs/by-name/mo/mopac/package.nix
+++ b/pkgs/by-name/mo/mopac/package.nix
@@ -42,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Semiempirical quantum chemistry";
     homepage = "https://github.com/openmopac/mopac";
+    # also mopac-makpol, mopac-param
+    mainProgram = "mopac";
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
