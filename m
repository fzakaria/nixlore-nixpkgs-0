From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] bws: enable structuredAttrs
Date: Mon, 23 Nov 2026 21:25:05 +0000
Message-ID: <592270.patch.9c9b05555cd0@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/9c9b05555cd0dc000141e4707eef34cd210ded76
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Sol)
---
 pkgs/by-name/bw/bws/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bw/bws/package.nix b/pkgs/by-name/bw/bws/package.nix
index 0e2e7f1c78ba..574ba5c61fe2 100644
--- a/pkgs/by-name/bw/bws/package.nix
+++ b/pkgs/by-name/bw/bws/package.nix
@@ -13,6 +13,8 @@
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "bws";
   version = "2.1.0";
 
