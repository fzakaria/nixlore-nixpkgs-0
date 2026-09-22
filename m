From: "Ketan Vijayvargiya" <vijayvar@amazon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dufs: add font44 as maintainer
Date: Tue, 22 Sep 2026 01:28:28 +0000
Message-ID: <565692.patch.4916c37bb38a@nixpkgs.nixlore.dev>
In-Reply-To: <565692@nixpkgs.nixlore.dev>
References: <565692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565692/commits/4916c37bb38a6d1b3dd791feabb43a61d6907fea
X-GitHub-Login: font44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Kiro CLI (gpt-5.6-sol)
---
 pkgs/by-name/du/dufs/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/du/dufs/package.nix b/pkgs/by-name/du/dufs/package.nix
index e5328d19f7a9..0e5de62bad63 100644
--- a/pkgs/by-name/du/dufs/package.nix
+++ b/pkgs/by-name/du/dufs/package.nix
@@ -53,6 +53,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mit
     ];
     maintainers = with lib.maintainers; [
+      font44
       holymonson
     ];
   };
