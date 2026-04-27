From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fork-cleaner: remove allowGoRefrences
Date: Mon, 27 Apr 2026 19:05:20 +0000
Message-ID: <514138.patch.a760365563dc@nixpkgs.nixlore.dev>
In-Reply-To: <514138@nixpkgs.nixlore.dev>
References: <514138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514138/commits/a760365563dc8e0e068fe073b3177efbdbd7cf45
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

its just wrong
---
 pkgs/by-name/fo/fork-cleaner/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/fo/fork-cleaner/package.nix b/pkgs/by-name/fo/fork-cleaner/package.nix
index 07c561ec15d2..57e745155c6c 100644
--- a/pkgs/by-name/fo/fork-cleaner/package.nix
+++ b/pkgs/by-name/fo/fork-cleaner/package.nix
@@ -19,10 +19,6 @@ buildGoModule {
 
   vendorHash = "sha256-+OlrXYjBiXtbMf/IRzj06J1yq2XdlQk54lnJtCmqymw=";
 
-  # allowGoReference adds the flag `-trimpath` which is also denoted by, fork-cleaner goreleaser config
-  #  <https://github.com/caarlos0/fork-cleaner/blob/645345bf97d751614270de4ade698ddbc53509c1/goreleaser.yml#L38>
-  allowGoReference = true;
-
   ldflags = [
     "-s"
     "-w"
