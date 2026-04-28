From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/42] diun: update changelog
Date: Tue, 28 Apr 2026 22:01:05 +0000
Message-ID: <514568.patch.a92d5b79b177@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/a92d5b79b177ef36c7b02c49e8cc18eb5b56fb08
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diun/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/diun/package.nix b/pkgs/by-name/di/diun/package.nix
index 8a492b58ecbf..4504630d5a4f 100644
--- a/pkgs/by-name/di/diun/package.nix
+++ b/pkgs/by-name/di/diun/package.nix
@@ -58,7 +58,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "CLI application to receive notifications when a Docker image is updated on a Docker registry";
     homepage = "https://crazymax.dev/diun";
-    changelog = "https://crazymax.dev/diun/changelog";
+    changelog = "https://crazymax.dev/diun/changelog/";
     license = lib.licenses.mit;
     mainProgram = "diun";
     maintainers = with lib.maintainers; [ Sped0n ];
