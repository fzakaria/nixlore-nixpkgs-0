From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] talosctl: remove myself from maintainers
Date: Tue, 28 Apr 2026 17:18:50 +0000
Message-ID: <514478.patch.dcf8e2f32880@nixpkgs.nixlore.dev>
In-Reply-To: <514478@nixpkgs.nixlore.dev>
References: <514478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514478/commits/dcf8e2f328801ead6213ee61db898a702ec2803e
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b737775109045386a101b25646705831bdcb5823)
---
 pkgs/by-name/ta/talosctl/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ta/talosctl/package.nix b/pkgs/by-name/ta/talosctl/package.nix
index e2b168478576..75b1b51e332c 100644
--- a/pkgs/by-name/ta/talosctl/package.nix
+++ b/pkgs/by-name/ta/talosctl/package.nix
@@ -54,7 +54,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://www.talos.dev/";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
-      flokli
       johanot
     ];
   };
