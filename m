From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/90] nixos/taler: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:15:44 +0000
Message-ID: <450933.patch.b9d98e5a868f@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/b9d98e5a868f15cc04deb925ff9e8b060617fe19
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/finance/taler/module.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/finance/taler/module.nix b/nixos/modules/services/finance/taler/module.nix
index 844601b19a38..33bfd5e6ba24 100644
--- a/nixos/modules/services/finance/taler/module.nix
+++ b/nixos/modules/services/finance/taler/module.nix
@@ -57,7 +57,7 @@ in
       default = { };
     };
     runtimeDir = lib.mkOption {
-      type = lib.types.str;
+      type = lib.types.path;
       default = "/run/taler-system-runtime/";
       description = ''
         Runtime directory shared between the taler services.
