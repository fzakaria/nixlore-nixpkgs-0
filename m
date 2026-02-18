From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.licenses.tsl: fix typo in `fullName`
Date: Wed, 18 Feb 2026 16:56:39 +0000
Message-ID: <491813.patch.7d233ecedee7@nixpkgs.nixlore.dev>
In-Reply-To: <491813@nixpkgs.nixlore.dev>
References: <491813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491813/commits/7d233ecedee741a26ed0182b30a361fe36e6a1a3
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 7a594d9d26f0..9ca884c690cc 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1416,7 +1416,7 @@ lib.mapAttrs mkLicense (
 
     tsl = {
       shortName = "TSL";
-      fullName = "Timescale License Agreegment";
+      fullName = "Timescale License Agreement";
       url = "https://github.com/timescale/timescaledb/blob/main/tsl/LICENSE-TIMESCALE";
       free = false;
     };
