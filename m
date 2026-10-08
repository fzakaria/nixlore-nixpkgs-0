From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] rabbitmqadmin-ng: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:38:07 +0000
Message-ID: <571730.patch.e2254b11ca28@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/e2254b11ca28f1801dafc19b651269a87981fd4c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rabbitmqadmin-ng/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ra/rabbitmqadmin-ng/package.nix b/pkgs/by-name/ra/rabbitmqadmin-ng/package.nix
index a26d7deadec3..8e942fbecb8a 100644
--- a/pkgs/by-name/ra/rabbitmqadmin-ng/package.nix
+++ b/pkgs/by-name/ra/rabbitmqadmin-ng/package.nix
@@ -22,8 +22,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [ openssl ];
   nativeBuildInputs = [ pkg-config ];
 
-  strictDeps = true;
-
   # This requires a running rabbitmq instance to communicate with that needs
   # to be set up by hand. It should be possible to run tests in the future
   # if we ever add a `rabbitmqTestHook`, similar to the `postgresqlTestHook`.
