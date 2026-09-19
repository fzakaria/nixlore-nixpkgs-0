From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/nextcloud: drop 32
Date: Sat, 19 Sep 2026 14:06:07 +0000
Message-ID: <564936.patch.95e9e42b9a53@nixpkgs.nixlore.dev>
In-Reply-To: <564936@nixpkgs.nixlore.dev>
References: <564936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564936/commits/95e9e42b9a533198e6bb8abde52304fd8de6e529
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index ab087cbce682..5b24f4f71cf9 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -465,7 +465,6 @@ in
       type = lib.types.package;
       description = "Which package to use for the Nextcloud instance.";
       relatedPackages = [
-        "nextcloud32"
         "nextcloud33"
         "nextcloud34"
       ];
