From: "famfo" <famfo@famfo.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swayfx-unwrapped: enable separateDebugInfo
Date: Fri, 12 Dec 2025 21:07:58 +0000
Message-ID: <470246.patch.20b22ed50298@nixpkgs.nixlore.dev>
In-Reply-To: <470246@nixpkgs.nixlore.dev>
References: <470246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470246/commits/20b22ed50298dca96cf640fb87c514bb74e7f2ab
X-GitHub-Login: famfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swayfx-unwrapped/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sw/swayfx-unwrapped/package.nix b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
index 4f324d6988da..6192c86efad2 100644
--- a/pkgs/by-name/sw/swayfx-unwrapped/package.nix
+++ b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-TZNN5pQhH/10DfntCfGHL1kuAceLMYbxwa4RFq7OmrQ=";
   };
 
+  separateDebugInfo = true;
+
   patches = [
     ./load-configuration-from-etc.patch
 
