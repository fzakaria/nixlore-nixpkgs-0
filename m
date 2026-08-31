From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/go2rtc: update config reference url
Date: Mon, 31 Aug 2026 14:18:14 +0000
Message-ID: <558416.patch.d1e212f891d5@nixpkgs.nixlore.dev>
In-Reply-To: <558416@nixpkgs.nixlore.dev>
References: <558416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558416/commits/d1e212f891d58bc7144d05c41c76e5fda798a35f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9bf15bed71f2b5cd91c0ac88bd2444889dd3ea8b)
---
 nixos/modules/services/video/go2rtc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/video/go2rtc/default.nix b/nixos/modules/services/video/go2rtc/default.nix
index 5f90943fdc2b..bd7cc6f13a03 100644
--- a/nixos/modules/services/video/go2rtc/default.nix
+++ b/nixos/modules/services/video/go2rtc/default.nix
@@ -35,7 +35,7 @@ in
       description = ''
         go2rtc configuration as a Nix attribute set.
 
-        See the [wiki](https://github.com/AlexxIT/go2rtc/wiki/Configuration) for possible configuration options.
+        See the [wiki](https://github.com/AlexxIT/go2rtc/blob/master/internal/app/README.md) for possible configuration options.
       '';
       type = submodule {
         freeformType = format.type;
