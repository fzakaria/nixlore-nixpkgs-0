From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] entire: enable structuredAttrs
Date: Mon, 23 Nov 2026 21:25:09 +0000
Message-ID: <592270.patch.3f703f297413@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/3f703f29741319752d43378a3ab5d6f5ce60f096
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Sol)
---
 pkgs/by-name/en/entire/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/en/entire/package.nix b/pkgs/by-name/en/entire/package.nix
index a3c3513c5513..3181395f459d 100644
--- a/pkgs/by-name/en/entire/package.nix
+++ b/pkgs/by-name/en/entire/package.nix
@@ -10,6 +10,8 @@
 }:
 
 buildGo127Module (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "entire";
   version = "0.13.3";
 
