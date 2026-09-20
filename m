From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cirrus-cli: fix license
Date: Sun, 20 Sep 2026 17:50:20 +0000
Message-ID: <565295.patch.74175fd8bd88@nixpkgs.nixlore.dev>
In-Reply-To: <565295@nixpkgs.nixlore.dev>
References: <565295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565295/commits/74175fd8bd885e4e5802712af4189edc12766506
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/ci/cirrus-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ci/cirrus-cli/package.nix b/pkgs/by-name/ci/cirrus-cli/package.nix
index d9452626d109..23f85cc8750e 100644
--- a/pkgs/by-name/ci/cirrus-cli/package.nix
+++ b/pkgs/by-name/ci/cirrus-cli/package.nix
@@ -38,7 +38,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "CLI for executing Cirrus tasks locally and in any CI";
     homepage = "https://github.com/cirruslabs/cirrus-cli";
-    license = lib.licenses.agpl3Plus;
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ techknowlogick ];
     mainProgram = "cirrus";
   };
