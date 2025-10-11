From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/90] nixos/vault-agent: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:15:33 +0000
Message-ID: <450933.patch.aee14b655e8f@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/aee14b655e8fa6fd925c16540c203a2362aad2ff
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/vault-agent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
index f78bacacc189..fd93f4d09839 100644
--- a/nixos/modules/services/security/vault-agent.nix
+++ b/nixos/modules/services/security/vault-agent.nix
@@ -53,7 +53,7 @@ let
                     options = {
                       pid_file = lib.mkOption {
                         default = "/run/${flavour}/${name}.pid";
-                        type = types.str;
+                        type = types.path;
                         description = ''
                           Path to use for the pid file.
                         '';
