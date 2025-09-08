From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] tantivy-go: add changelog
Date: Mon, 08 Sep 2025 02:30:37 +0000
Message-ID: <441095.patch.51b9f74ff40d@nixpkgs.nixlore.dev>
In-Reply-To: <441095@nixpkgs.nixlore.dev>
References: <441095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441095/commits/51b9f74ff40d43540a2c4a8d183c704c1ee05792
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tantivy-go/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ta/tantivy-go/package.nix b/pkgs/by-name/ta/tantivy-go/package.nix
index 9cc986c87a6f..f9c85be817f5 100644
--- a/pkgs/by-name/ta/tantivy-go/package.nix
+++ b/pkgs/by-name/ta/tantivy-go/package.nix
@@ -27,6 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Tantivy go bindings";
     homepage = "https://github.com/anyproto/tantivy-go";
+    changelog = "https://github.com/anyproto/tantivy-go/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       autrimpo
