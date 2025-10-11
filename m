From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/90] nixos/bind: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:15:49 +0000
Message-ID: <450933.patch.81eff5f602a7@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/81eff5f602a7feb38b3afeb571f9d4f0a3540755
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/bind.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index bc8934eb8fa1..daa8fc3dd299 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -225,7 +225,7 @@ in
       };
 
       directory = lib.mkOption {
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/run/named";
         description = "Working directory of BIND.";
       };
