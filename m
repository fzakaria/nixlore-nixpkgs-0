From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/38] mongodb-cli: enable structuredAttrs
Date: Fri, 20 Nov 2026 18:46:54 +0000
Message-ID: <590958.patch.d01f964d7846@nixpkgs.nixlore.dev>
In-Reply-To: <590958@nixpkgs.nixlore.dev>
References: <590958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590958/commits/d01f964d7846e1d96b1bdc363f63caa7d9f24f74
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Sol)
---
 pkgs/by-name/mo/mongodb-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mo/mongodb-cli/package.nix b/pkgs/by-name/mo/mongodb-cli/package.nix
index 18df38f16a63..eb1887a2ebe9 100644
--- a/pkgs/by-name/mo/mongodb-cli/package.nix
+++ b/pkgs/by-name/mo/mongodb-cli/package.nix
@@ -8,6 +8,8 @@
 }:
 
 buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "mongodb-cli";
   version = "2.0.9";
 
