From: "FrdrCkII" <FrdrCkII@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] sjmcl: fix meta.changelog `src.rev` does not work when using mirror sites
Date: Sat, 14 Mar 2026 07:05:06 +0000
Message-ID: <499766.patch.17a39c1fbdc2@nixpkgs.nixlore.dev>
In-Reply-To: <499766@nixpkgs.nixlore.dev>
References: <499766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499766/commits/17a39c1fbdc275d7b3ce264559f6d0e8b85d615e
X-GitHub-Login: FrdrCkII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sj/sjmcl-unwrapped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sj/sjmcl-unwrapped/package.nix b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
index c0519fca5c10..b7228c5ba9ac 100644
--- a/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
+++ b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
@@ -71,7 +71,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "A Minecraft launcher from @SJMC-Dev";
     homepage = "https://github.com/UNIkeEN/SJMCL";
-    changelog = "https://github.com/UNIkeEN/SJMCL/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/UNIkeEN/SJMCL/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ FrdrCkII ];
     mainProgram = "SJMCL";
