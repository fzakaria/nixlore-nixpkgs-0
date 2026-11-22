From: "masanork" <2642715+masanork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ibisoffice: enable structured attributes
Date: Sun, 22 Nov 2026 07:59:23 +0000
Message-ID: <591630.patch.71b8ee8392fb@nixpkgs.nixlore.dev>
In-Reply-To: <591630@nixpkgs.nixlore.dev>
References: <591630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591630/commits/71b8ee8392fbe79646532c839e7ddfcd636c6dc9
X-GitHub-Login: masanork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ib/ibisoffice/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ib/ibisoffice/package.nix b/pkgs/by-name/ib/ibisoffice/package.nix
index 50c05a93d5a6..4830628ca1c3 100644
--- a/pkgs/by-name/ib/ibisoffice/package.nix
+++ b/pkgs/by-name/ib/ibisoffice/package.nix
@@ -14,6 +14,8 @@
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "ibisoffice";
   version = "0.8.9";
 
