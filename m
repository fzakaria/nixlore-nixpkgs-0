From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] antu-icons: enable structuredAttrs and strictDeps
Date: Mon, 23 Nov 2026 21:25:00 +0000
Message-ID: <592270.patch.6bc15e640340@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/6bc15e6403402b6722f99be701c626d097ddd123
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Sol)
---
 pkgs/by-name/an/antu-icons/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/an/antu-icons/package.nix b/pkgs/by-name/an/antu-icons/package.nix
index 19b8322b5128..9309fb50ed03 100644
--- a/pkgs/by-name/an/antu-icons/package.nix
+++ b/pkgs/by-name/an/antu-icons/package.nix
@@ -6,6 +6,9 @@
 }:
 
 stdenvNoCC.mkDerivation {
+  __structuredAttrs = true;
+  strictDeps = true;
+
   pname = "antu-icons";
   version = "2.0"; # https://www.opendesktop.org/p/1188266/
 
