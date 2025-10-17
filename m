From: "0xrsydn" <rafayrussani@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] claude-code: add _0xrsydn as maintainer
Date: Fri, 17 Oct 2025 17:30:15 +0000
Message-ID: <452996.patch.58706de56552@nixpkgs.nixlore.dev>
In-Reply-To: <452996@nixpkgs.nixlore.dev>
References: <452996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452996/commits/58706de56552e5737de6a159a4333076a451dc92
X-GitHub-Login: 0xrsydn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-code/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index 2d6fc91e4fcf..34557121295e 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -49,6 +49,7 @@ buildNpmPackage (finalAttrs: {
     downloadPage = "https://www.npmjs.com/package/@anthropic-ai/claude-code";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
+      _0xrsydn
       malo
       markus1189
       omarjatoi
