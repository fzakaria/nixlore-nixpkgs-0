From: "ItzEmoji" <no-reply@itzemoji.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] aeroflare: fix changelog definition
Date: Sun, 19 Jul 2026 18:01:38 +0000
Message-ID: <543567.patch.86f58b5a60de@nixpkgs.nixlore.dev>
In-Reply-To: <543567@nixpkgs.nixlore.dev>
References: <543567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543567/commits/86f58b5a60ded639d352a0a80f04467510bf5403
X-GitHub-Login: ItzEmoji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aeroflare/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ae/aeroflare/package.nix b/pkgs/by-name/ae/aeroflare/package.nix
index bf0af20d4289..3d5210aa94b7 100644
--- a/pkgs/by-name/ae/aeroflare/package.nix
+++ b/pkgs/by-name/ae/aeroflare/package.nix
@@ -34,7 +34,7 @@ buildGoModule (finalAttrs: {
   meta = with lib; {
     description = "OCI-based Nix-Binary-Cache written in Go";
     homepage = "https://github.com/itzemoji/aeroflare";
-    changelog = "https://github.com/itzemoji/aeroflare/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/itzemoji/aeroflare/blob/${finalAttrs.version}/CHANGELOG.md";
     platforms = platforms.unix;
     license = licenses.gpl3Only;
     maintainers = with lib.maintainers; [ itzemoji ];
