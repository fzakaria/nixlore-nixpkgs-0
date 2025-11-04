From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ulid: add defelo to maintainers
Date: Tue, 04 Nov 2025 12:43:33 +0000
Message-ID: <458453.patch.c282c8728c14@nixpkgs.nixlore.dev>
In-Reply-To: <458453@nixpkgs.nixlore.dev>
References: <458453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458453/commits/c282c8728c1477fdcf3535c31c798e6ce45959d8
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ul/ulid/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ul/ulid/package.nix b/pkgs/by-name/ul/ulid/package.nix
index 7351050329f0..dce41f939ec0 100644
--- a/pkgs/by-name/ul/ulid/package.nix
+++ b/pkgs/by-name/ul/ulid/package.nix
@@ -35,7 +35,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/oklog/ulid";
     changelog = "https://github.com/oklog/ulid/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ defelo ];
     mainProgram = "ulid";
   };
 })
