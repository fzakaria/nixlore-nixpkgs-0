From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 83/90] nixos/cntlm: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:46 +0000
Message-ID: <450933.patch.183f131bd48b@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/183f131bd48b1b89e86519978c552ebb8ce0b5e4
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cntlm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/cntlm.nix b/nixos/modules/services/networking/cntlm.nix
index 13a9bb7b04ec..1e33a6d20f3f 100644
--- a/nixos/modules/services/networking/cntlm.nix
+++ b/nixos/modules/services/networking/cntlm.nix
@@ -52,7 +52,7 @@ in
 
     password = lib.mkOption {
       default = "/etc/cntlm.password";
-      type = lib.types.str;
+      type = lib.types.path;
       description = "Proxy account password. Note: use chmod 0600 on /etc/cntlm.password for security.";
     };
 
