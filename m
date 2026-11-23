From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] textcompare: enable structuredAttrs
Date: Mon, 23 Nov 2026 21:25:50 +0000
Message-ID: <592270.patch.796baabcd7f9@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/796baabcd7f9f56684ce6aeb53627c6ac746918a
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Sol)
---
 pkgs/by-name/te/textcompare/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/te/textcompare/package.nix b/pkgs/by-name/te/textcompare/package.nix
index b00558641e1c..8e76b5e4b043 100644
--- a/pkgs/by-name/te/textcompare/package.nix
+++ b/pkgs/by-name/te/textcompare/package.nix
@@ -15,6 +15,8 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "textcompare";
   version = "0.1.12";
 
