From: "shutdaun" <rostics@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] tcprelay: update hash after adding LICENSE
Date: Wed, 06 May 2026 19:36:40 +0000
Message-ID: <517418.patch.803acff3e468@nixpkgs.nixlore.dev>
In-Reply-To: <517418@nixpkgs.nixlore.dev>
References: <517418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517418/commits/803acff3e468bdeeadbc91ed2fa168b086b91353
X-GitHub-Login: shutdaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcprelay/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tc/tcprelay/package.nix b/pkgs/by-name/tc/tcprelay/package.nix
index bf5f62094a30..06d6f5eaa48e 100644
--- a/pkgs/by-name/tc/tcprelay/package.nix
+++ b/pkgs/by-name/tc/tcprelay/package.nix
@@ -12,7 +12,7 @@ buildGoModule rec {
     owner = "overhead";
     repo = "tcp-relay";
     rev = "v${version}";
-    hash = "sha256-CzaZycn6Z9wVIQ2GNX7MN8SJt17ANMmh4meeOl1yKMM=";
+    hash = "sha256-GmYIkUBPjxKDhVlrEIFX3s0DacIoOtQWM67gkXV1H/Q=";
   };
 
   vendorHash = null;
