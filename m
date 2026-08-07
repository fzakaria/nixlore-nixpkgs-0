From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixos/smartd: add h7x4 as maintainer
Date: Fri, 07 Aug 2026 23:36:48 +0000
Message-ID: <550343.patch.3589e37706a0@nixpkgs.nixlore.dev>
In-Reply-To: <550343@nixpkgs.nixlore.dev>
References: <550343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550343/commits/3589e37706a05b65d14ebcaa12a5a64e36f529aa
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/smartd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/monitoring/smartd.nix b/nixos/modules/services/monitoring/smartd.nix
index d676a0f3f797..1549f4000bd2 100644
--- a/nixos/modules/services/monitoring/smartd.nix
+++ b/nixos/modules/services/monitoring/smartd.nix
@@ -10,6 +10,8 @@ let
   opt = options.services.smartd;
 in
 {
+  meta.maintainers = [ lib.maintainers.h7x4 ];
+
   options.services.smartd = {
     enable = lib.mkEnableOption "smartd daemon from `smartmontools` package";
 
