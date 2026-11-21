From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/movim: include forgotten flags
Date: Sat, 21 Nov 2026 05:45:40 +0000
Message-ID: <591174.patch.95322f701db2@nixpkgs.nixlore.dev>
In-Reply-To: <591174@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174/commits/95322f701db2d8b33f7a2dbe699bee5d2fc1b794
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121054540.T-6j0jp_5UPIYOSua3wYUuz8Oe6HaHOIG_67hi2Kiq8@z>

---
 nixos/modules/services/web-apps/movim.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index 34ca2a706de9..753c7fdd2be9 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -890,7 +890,7 @@ in
             );
           in
           ''
-            ${lib.getExe cfg.finalPackage} config ${podConfigFlags}
+            ${lib.getExe cfg.finalPackage} ${flags} config ${podConfigFlags}
           ''
         );
       };
