From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wandb: enable structuredAttrs for wandb-core
Date: Sun, 01 Nov 2026 00:18:21 +0000
Message-ID: <581600.patch.51d7532272ae@nixpkgs.nixlore.dev>
In-Reply-To: <581600@nixpkgs.nixlore.dev>
References: <581600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581600/commits/51d7532272aeed48682c8a8afc2fa3fcbaf2b6bd
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wandb/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index aa4ceddb3bd6..f93fd780dbdd 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -155,6 +155,8 @@ let
     pname = "wandb-core";
     inherit src version;
 
+    __structuredAttrs = true;
+
     sourceRoot = "${src.name}/core";
 
     postPatch =
