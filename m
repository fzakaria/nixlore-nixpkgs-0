From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbox: add felbinger to maintainers list
Date: Sat, 19 Sep 2026 07:54:23 +0000
Message-ID: <564815.patch.296cc37a6bbe@nixpkgs.nixlore.dev>
In-Reply-To: <564815@nixpkgs.nixlore.dev>
References: <564815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564815/commits/296cc37a6bbeec1ae62637262be34c37059c930f
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/netbox/package.nix b/pkgs/by-name/ne/netbox/package.nix
index 1f4b1019198e..249f5c8a072d 100644
--- a/pkgs/by-name/ne/netbox/package.nix
+++ b/pkgs/by-name/ne/netbox/package.nix
@@ -162,6 +162,7 @@ py.pkgs.buildPythonApplication (finalAttrs: {
     maintainers = with lib.maintainers; [
       minijackson
       transcaffeine
+      felbinger
     ];
   };
 })
