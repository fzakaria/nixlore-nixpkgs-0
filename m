From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.wandb: enable structuredAttrs for wandb-symon
Date: Thu, 26 Nov 2026 00:59:40 +0000
Message-ID: <593371.patch.e6dc1284e81b@nixpkgs.nixlore.dev>
In-Reply-To: <593371@nixpkgs.nixlore.dev>
References: <593371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593371/commits/e6dc1284e81b8da8219147e97b921afce758e9db
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wandb/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index f93fd780dbdd..ee6ef93826bc 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -98,6 +98,8 @@ let
     version = "0.8.0";
     inherit src;
 
+    __structuredAttrs = true;
+
     sourceRoot = "${src.name}/symon";
 
     cargoHash = "sha256-ZMa3aGbp4AtFBmATEua+woRlI9l7nTxfrevPcoZ3s1Y=";
