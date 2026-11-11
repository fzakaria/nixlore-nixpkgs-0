From: "jihoo" <jihoop0620@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] shady: enable structured attributes
Date: Wed, 11 Nov 2026 12:56:11 +0000
Message-ID: <586700.patch.43898d9da560@nixpkgs.nixlore.dev>
In-Reply-To: <586700@nixpkgs.nixlore.dev>
References: <586700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586700/commits/43898d9da560883390b6087cb3cf83c1bd11a804
X-GitHub-Login: jihoo12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/sh/shady/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sh/shady/package.nix b/pkgs/by-name/sh/shady/package.nix
index d25e813574f1..8ea51ec1acd7 100644
--- a/pkgs/by-name/sh/shady/package.nix
+++ b/pkgs/by-name/sh/shady/package.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-a0NKZkHbJmOeHYLWnxdWylCAO9++9w9Qp8tvWX3KR4Y=";
   };
 
+  __structuredAttrs = true;
   strictDeps = true;
 
   depsBuildBuild = [ pkg-config ];
