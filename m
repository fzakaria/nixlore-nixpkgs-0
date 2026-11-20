From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/38] mongodb-atlas-cli: enable structuredAttrs
Date: Fri, 20 Nov 2026 18:46:53 +0000
Message-ID: <590958.patch.01bdeda4e1cf@nixpkgs.nixlore.dev>
In-Reply-To: <590958@nixpkgs.nixlore.dev>
References: <590958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590958/commits/01bdeda4e1cfa0e78ec1745f363eaed348f19a2f
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Sol)
---
 pkgs/by-name/mo/mongodb-atlas-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mo/mongodb-atlas-cli/package.nix b/pkgs/by-name/mo/mongodb-atlas-cli/package.nix
index d815c5e0b2ee..1b2ca5fbf6d0 100644
--- a/pkgs/by-name/mo/mongodb-atlas-cli/package.nix
+++ b/pkgs/by-name/mo/mongodb-atlas-cli/package.nix
@@ -10,6 +10,8 @@
 }:
 
 buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "mongodb-atlas-cli";
   version = "1.59.1";
 
