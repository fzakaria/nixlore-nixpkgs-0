From: "blokyk" <courvoisier.zoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yosys: set meta.mainProgram to "yosys"
Date: Sat, 20 Dec 2025 01:20:46 +0000
Message-ID: <472565.patch.9f84b1eab56e@nixpkgs.nixlore.dev>
In-Reply-To: <472565@nixpkgs.nixlore.dev>
References: <472565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472565/commits/9f84b1eab56e8784fd12d999c1ace191eccbf2b0
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yosys/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
index 477b3cebdfa4..bd4d637727c6 100644
--- a/pkgs/by-name/yo/yosys/package.nix
+++ b/pkgs/by-name/yo/yosys/package.nix
@@ -196,6 +196,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/YosysHQ/yosys/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.isc;
     platforms = lib.platforms.all;
+    mainProgram = "yosys";
     maintainers = with lib.maintainers; [
       shell
       thoughtpolice
