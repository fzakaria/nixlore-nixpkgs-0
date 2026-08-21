From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] faac: specify meta.mainProgram
Date: Fri, 21 Aug 2026 15:19:52 +0000
Message-ID: <555094.patch.3efaf870c29d@nixpkgs.nixlore.dev>
In-Reply-To: <555094@nixpkgs.nixlore.dev>
References: <555094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555094/commits/3efaf870c29d63b95bb169e25a4605135a66b0df
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faac/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fa/faac/package.nix b/pkgs/by-name/fa/faac/package.nix
index 18274582b59f..464d17f16fa9 100644
--- a/pkgs/by-name/fa/faac/package.nix
+++ b/pkgs/by-name/fa/faac/package.nix
@@ -48,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Open source MPEG-4 and MPEG-2 AAC encoder";
     homepage = "https://github.com/knik0/faac";
     pkgConfigModules = [ "faac" ];
+    mainProgram = "faac";
     license = lib.licenses.unfreeRedistributable;
     maintainers = with lib.maintainers; [ tmarkus ];
     platforms = lib.platforms.all;
