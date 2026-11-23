From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] typer: enable structuredAttrs
Date: Mon, 23 Nov 2026 21:25:51 +0000
Message-ID: <592270.patch.10a91a2bc5a0@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/10a91a2bc5a0f1f7b0f28aa0f459e58447bcf293
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Sol)
---
 pkgs/by-name/ty/typer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ty/typer/package.nix b/pkgs/by-name/ty/typer/package.nix
index a5c1f975d3c4..3df4501922e7 100644
--- a/pkgs/by-name/ty/typer/package.nix
+++ b/pkgs/by-name/ty/typer/package.nix
@@ -6,6 +6,8 @@
 }:
 
 buildGoModule {
+  __structuredAttrs = true;
+
   pname = "typer";
   version = "0-unstable-2024-05-25";
 
