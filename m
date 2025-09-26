From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] ente-cli: add maintainer iedame
Date: Fri, 26 Sep 2025 00:11:02 +0000
Message-ID: <446194.patch.e3b13f9d3787@nixpkgs.nixlore.dev>
In-Reply-To: <446194@nixpkgs.nixlore.dev>
References: <446194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446194/commits/e3b13f9d3787eefac8f20294aa8cd392fb1d48c5
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 959ffd1126227334d0cfcf5a4ae9837a357c6d34)
---
 pkgs/by-name/en/ente-cli/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/ente-cli/package.nix b/pkgs/by-name/en/ente-cli/package.nix
index 4d909100026f..72bcdd88444b 100644
--- a/pkgs/by-name/en/ente-cli/package.nix
+++ b/pkgs/by-name/en/ente-cli/package.nix
@@ -86,8 +86,9 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/ente-io/ente/tree/main/cli#readme";
     changelog = "https://github.com/ente-io/ente/releases/tag/cli-v${finalAttrs.version}";
     license = lib.licenses.agpl3Only;
-    maintainers = [
-      lib.maintainers.zi3m5f
+    maintainers = with lib.maintainers; [
+      zi3m5f
+      iedame
     ];
     mainProgram = "ente";
   };
