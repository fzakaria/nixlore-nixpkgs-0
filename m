From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/boot.tmp: fix description rendering
Date: Thu, 06 Nov 2025 15:39:29 +0000
Message-ID: <459179.patch.d24ec930d543@nixpkgs.nixlore.dev>
In-Reply-To: <459179@nixpkgs.nixlore.dev>
References: <459179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459179/commits/d24ec930d54374f9b34c0de5c06e19c48c142d85
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/tmp.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
index f927ba1c9c90..c8286979ff41 100644
--- a/nixos/modules/system/boot/tmp.nix
+++ b/nixos/modules/system/boot/tmp.nix
@@ -41,10 +41,10 @@ in
         default = "never";
         example = "within_size";
         description = ''
-          never        - Do not allocate huge memory pages. This is the default.
-          always       - Attempt to allocate huge memory page every time a new page is needed.
-          within_size  - Only allocate huge memory pages if it will be fully within i_size. Also respect madvise(2) hints. Recommended.
-          advise       - Only allocate huge memory pages if requested with madvise(2).
+          - `never`        - Do not allocate huge memory pages. This is the default.
+          - `always`       - Attempt to allocate huge memory page every time a new page is needed.
+          - `within_size`  - Only allocate huge memory pages if it will be fully within i_size. Also respect madvise(2) hints. Recommended.
+          - `advise`       - Only allocate huge memory pages if requested with madvise(2).
         '';
       };
 
