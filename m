From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/38] repgrep: enable structuredAttrs
Date: Fri, 20 Nov 2026 18:47:03 +0000
Message-ID: <590958.patch.fcc55dc7a61f@nixpkgs.nixlore.dev>
In-Reply-To: <590958@nixpkgs.nixlore.dev>
References: <590958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590958/commits/fcc55dc7a61f7a0d8e51059c49ee7fdb18a0d064
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Sol)
---
 pkgs/by-name/re/repgrep/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/repgrep/package.nix b/pkgs/by-name/re/repgrep/package.nix
index d245b48753fd..48728cafdb49 100644
--- a/pkgs/by-name/re/repgrep/package.nix
+++ b/pkgs/by-name/re/repgrep/package.nix
@@ -10,6 +10,8 @@
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "repgrep";
   version = "0.17.1";
 
