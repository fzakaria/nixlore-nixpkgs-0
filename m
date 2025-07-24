From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nmh: add normalcea as maintainer
Date: Thu, 24 Jul 2025 01:12:19 +0000
Message-ID: <427926.patch.4cd4d503ef65@nixpkgs.nixlore.dev>
In-Reply-To: <427926@nixpkgs.nixlore.dev>
References: <427926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427926/commits/4cd4d503ef6500588af145fe5438563ca6cd4ede
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nm/nmh/package.nix b/pkgs/by-name/nm/nmh/package.nix
index e4848e915cee..f4426b4b68dc 100644
--- a/pkgs/by-name/nm/nmh/package.nix
+++ b/pkgs/by-name/nm/nmh/package.nix
@@ -90,6 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
       claws-mail's mail folders.  Most other mail clients have migrated to
       maildir.
     '';
+    maintainers = with lib.maintainers; [ normalcea ];
   };
 
 })
