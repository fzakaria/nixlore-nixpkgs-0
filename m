From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npb: add changelog
Date: Sun, 13 Sep 2026 19:05:15 +0000
Message-ID: <562984.patch.b9ee02490a41@nixpkgs.nixlore.dev>
In-Reply-To: <562984@nixpkgs.nixlore.dev>
References: <562984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562984/commits/b9ee02490a41abb44323b8929e1de4e9603b9e42
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npb/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/np/npb/package.nix b/pkgs/by-name/np/npb/package.nix
index 422282af1ef8..4c5fd6d847a6 100644
--- a/pkgs/by-name/np/npb/package.nix
+++ b/pkgs/by-name/np/npb/package.nix
@@ -76,6 +76,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
     mainProgram = "npb";
     homepage = "https://github.com/samestep/npb";
+    changelog = "https://github.com/samestep/npb/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       samestep
