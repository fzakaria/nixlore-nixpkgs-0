From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/grav: remove X-XSS-Protection
Date: Tue, 02 Sep 2025 18:42:14 +0000
Message-ID: <439676.patch.37ddd5a08dd3@nixpkgs.nixlore.dev>
In-Reply-To: <439676@nixpkgs.nixlore.dev>
References: <439676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439676/commits/37ddd5a08dd3bee38908bb93e50ffe4ac99caf4b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See <https://github.com/NixOS/nixpkgs/issues/438800>.

(cherry picked from commit 90c505624bf4de0f29d27cb27fd5de8fdf15d9e7)
---
 nixos/modules/services/web-apps/grav.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/grav.nix b/nixos/modules/services/web-apps/grav.nix
index 3874f6452106..4feb67cfcadf 100644
--- a/nixos/modules/services/web-apps/grav.nix
+++ b/nixos/modules/services/web-apps/grav.nix
@@ -231,7 +231,6 @@ in
           extraConfig = ''
             index index.php index.html /index.php$request_uri;
             add_header X-Content-Type-Options nosniff;
-            add_header X-XSS-Protection "1; mode=block";
             add_header X-Download-Options noopen;
             add_header X-Permitted-Cross-Domain-Policies none;
             add_header X-Frame-Options sameorigin;
