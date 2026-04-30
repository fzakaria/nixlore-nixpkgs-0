From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/53] oapi-codegen: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:50 +0000
Message-ID: <514908.patch.ba1c791b4c96@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/ba1c791b4c96e4274d5f108b5ca929bd642068f0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oa/oapi-codegen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oa/oapi-codegen/package.nix b/pkgs/by-name/oa/oapi-codegen/package.nix
index ce99048914e9..8cf386b198fe 100644
--- a/pkgs/by-name/oa/oapi-codegen/package.nix
+++ b/pkgs/by-name/oa/oapi-codegen/package.nix
@@ -26,8 +26,8 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Go client and server OpenAPI 3 generator";
-    homepage = "https://github.com/deepmap/oapi-codegen";
-    changelog = "https://github.com/deepmap/oapi-codegen/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/oapi-codegen/oapi-codegen";
+    changelog = "https://github.com/oapi-codegen/oapi-codegen/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ j4m3s ];
     mainProgram = "oapi-codegen";
