From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/90] nixos/ollama: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:15:24 +0000
Message-ID: <450933.patch.8d1ab2a201dc@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/8d1ab2a201dc9bd683dcb8fbc33e553a38d55b30
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/ollama.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
index 6c45952b8ce7..2cb7e6fafc0e 100644
--- a/nixos/modules/services/misc/ollama.nix
+++ b/nixos/modules/services/misc/ollama.nix
@@ -63,7 +63,7 @@ in
       };
 
       home = lib.mkOption {
-        type = types.str;
+        type = types.path;
         default = "/var/lib/ollama";
         example = "/home/foo";
         description = ''
@@ -71,7 +71,7 @@ in
         '';
       };
       models = lib.mkOption {
-        type = types.str;
+        type = types.path;
         default = "${cfg.home}/models";
         defaultText = "\${config.services.ollama.home}/models";
         example = "/path/to/ollama/models";
