From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.wandb: enable structuredAttrs for parquet-rust-wrapper
Date: Thu, 26 Nov 2026 00:59:41 +0000
Message-ID: <593371.patch.c0e40f2b9b77@nixpkgs.nixlore.dev>
In-Reply-To: <593371@nixpkgs.nixlore.dev>
References: <593371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593371/commits/c0e40f2b9b7758d6259325f861866969819cd2d2
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wandb/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index ee6ef93826bc..b83337740d5c 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -127,6 +127,8 @@ let
     version = "0.1.1";
     inherit src;
 
+    __structuredAttrs = true;
+
     sourceRoot = "${src.name}/parquet-rust-wrapper";
 
     cargoHash = "sha256-F68Rvfc04eI/y0Z5tGtQn4zEmqLuMZGZiKEh2HMFi/g=";
