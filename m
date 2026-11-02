From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] garage_1: mark as eol
Date: Mon, 02 Nov 2026 00:03:22 +0000
Message-ID: <582016.patch.47882b37792a@nixpkgs.nixlore.dev>
In-Reply-To: <582016@nixpkgs.nixlore.dev>
References: <582016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582016/commits/47882b37792ad456de8ed5b9fad35603e5c7c529
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/garage/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index d163c4f66f24..7e66cc8a9a7f 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -120,6 +120,7 @@ in
     version = "1.3.1";
     hash = "sha256-wkCnJmbulnhzwHvzdpzh9MRceOzmPdhOogffwhqNGPg=";
     cargoHash = "sha256-jfYe2A6zkVgTLrWBDbahICSKCRO3FwsBPNSVFapH0Rs=";
+    eol = true;
   };
 
   garage_2 = generic {
