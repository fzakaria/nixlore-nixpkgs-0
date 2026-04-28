From: "Samuel Silva" <samuel@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] renode: fix changelog URL
Date: Tue, 28 Apr 2026 13:57:35 +0000
Message-ID: <514427.patch.31e27c6026d9@nixpkgs.nixlore.dev>
In-Reply-To: <514427@nixpkgs.nixlore.dev>
References: <514427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514427/commits/31e27c6026d96e86960d2fa6dcbfafbaad9b5762
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The renode GitHub tags use a `v` prefix (e.g., `v1.16.1`),
but the changelog URL was missing it, resulting in a 404.
---
 pkgs/by-name/re/renode/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
index 8bf600a1dfd4..da4725f6974b 100644
--- a/pkgs/by-name/re/renode/package.nix
+++ b/pkgs/by-name/re/renode/package.nix
@@ -182,7 +182,7 @@ buildDotnetModule rec {
   passthru.updateScript = ./update.sh;
 
   meta = {
-    changelog = "https://github.com/renode/renode/blob/${version}/CHANGELOG.rst";
+    changelog = "https://github.com/renode/renode/blob/v${version}/CHANGELOG.rst";
     description = "Virtual development framework for complex embedded systems";
     downloadPage = "https://github.com/renode/renode";
     homepage = "https://renode.io";
