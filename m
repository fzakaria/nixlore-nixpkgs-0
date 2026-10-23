From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] docker-credential-helpers: add dfjay to maintainers
Date: Fri, 23 Oct 2026 09:30:39 +0000
Message-ID: <577730.patch.769fb491980d@nixpkgs.nixlore.dev>
In-Reply-To: <577730@nixpkgs.nixlore.dev>
References: <577730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577730/commits/769fb491980d9e287a0efaefdd64860a3d133375
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/do/docker-credential-helpers/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/docker-credential-helpers/package.nix b/pkgs/by-name/do/docker-credential-helpers/package.nix
index c7cf6e8a2ea1..c05d739f3f9f 100644
--- a/pkgs/by-name/do/docker-credential-helpers/package.nix
+++ b/pkgs/by-name/do/docker-credential-helpers/package.nix
@@ -67,7 +67,7 @@ buildGoModule rec {
       description = "Suite of programs to use native stores to keep Docker credentials safe";
       homepage = "https://github.com/docker/docker-credential-helpers";
       license = lib.licenses.mit;
-      maintainers = [ ];
+      maintainers = with lib.maintainers; [ dfjay ];
     }
     // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
       mainProgram = "docker-credential-osxkeychain";
