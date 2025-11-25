From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] caddy: Add changelog
Date: Tue, 25 Nov 2025 15:14:08 +0000
Message-ID: <464956.patch.804d072bf49b@nixpkgs.nixlore.dev>
In-Reply-To: <464956@nixpkgs.nixlore.dev>
References: <464956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464956/commits/804d072bf49bb5fbfacf58c013b4036053210b5e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bf9f78f87ddb3237547f439bae984ba3d8d11d60)
---
 pkgs/by-name/ca/caddy/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
index 2c071a475f60..87ab46c64e38 100644
--- a/pkgs/by-name/ca/caddy/package.nix
+++ b/pkgs/by-name/ca/caddy/package.nix
@@ -90,6 +90,7 @@ buildGo125Module (finalAttrs: {
   meta = {
     homepage = "https://caddyserver.com";
     description = "Fast and extensible multi-platform HTTP/1-2-3 web server with automatic HTTPS";
+    changelog = "https://github.com/caddyserver/caddy/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     mainProgram = "caddy";
     maintainers = with lib.maintainers; [
