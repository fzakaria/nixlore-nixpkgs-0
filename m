From: "Carsen Klock" <carsenk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Update pkgs/by-name/ma/mactop/package.nix
Date: Wed, 07 Jan 2026 09:59:02 +0000
Message-ID: <477686.patch.2e677bb61ccd@nixpkgs.nixlore.dev>
In-Reply-To: <477686@nixpkgs.nixlore.dev>
References: <477686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477686/commits/2e677bb61ccd31179a8edea7f0deffd677b05259
X-GitHub-Login: metaspartan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: İlkecan Bozdoğan <ilkecan@protonmail.com>
---
 pkgs/by-name/ma/mactop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mactop/package.nix b/pkgs/by-name/ma/mactop/package.nix
index 33e8d6172344..2c203c91f3cb 100644
--- a/pkgs/by-name/ma/mactop/package.nix
+++ b/pkgs/by-name/ma/mactop/package.nix
@@ -5,7 +5,7 @@
   versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "mactop";
   version = "2.0.6";
 
