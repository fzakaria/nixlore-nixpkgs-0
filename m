From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/38] lucky-commit: enable structuredAttrs
Date: Fri, 20 Nov 2026 18:46:52 +0000
Message-ID: <590958.patch.1fbf9bf7481c@nixpkgs.nixlore.dev>
In-Reply-To: <590958@nixpkgs.nixlore.dev>
References: <590958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590958/commits/1fbf9bf7481c08bd75f9b4fb8469cf3ca23f3b32
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Sol)
---
 pkgs/by-name/lu/lucky-commit/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/lu/lucky-commit/package.nix b/pkgs/by-name/lu/lucky-commit/package.nix
index 46e497355367..4fc14fd89b69 100644
--- a/pkgs/by-name/lu/lucky-commit/package.nix
+++ b/pkgs/by-name/lu/lucky-commit/package.nix
@@ -8,6 +8,8 @@
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "lucky-commit";
   version = "2.2.5";
 
