From: "Evan Hatch" <44220750+evanlhatch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/by-name/be/beyla/package.nix
Date: Tue, 17 Feb 2026 23:27:49 +0000
Message-ID: <491544.patch.8d70a3bd4ce0@nixpkgs.nixlore.dev>
In-Reply-To: <491544@nixpkgs.nixlore.dev>
References: <491544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491544/commits/8d70a3bd4ce07ad251157cbcef5710587c0206f2
X-GitHub-Login: evanlhatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de>
---
 pkgs/by-name/be/beyla/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/beyla/package.nix b/pkgs/by-name/be/beyla/package.nix
index 53187aa81b59..22e1cf55d502 100644
--- a/pkgs/by-name/be/beyla/package.nix
+++ b/pkgs/by-name/be/beyla/package.nix
@@ -51,7 +51,7 @@ buildGoModule (finalAttrs: {
       application observability events for HTTP/S and gRPC services.
     '';
     homepage = "https://github.com/grafana/beyla";
-    changelog = "https://github.com/grafana/beyla/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/grafana/beyla/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ evanlhatch ];
     mainProgram = "beyla";
