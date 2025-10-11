From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 88/90] nixos/gocd-server: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:51 +0000
Message-ID: <450933.patch.e73d9b5083ce@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/e73d9b5083ce70376511cd291e11143030d96d37
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/gocd-server/default.nix     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/gocd-server/default.nix b/nixos/modules/services/continuous-integration/gocd-server/default.nix
index de4403b30208..3dc4276d3499 100644
--- a/nixos/modules/services/continuous-integration/gocd-server/default.nix
+++ b/nixos/modules/services/continuous-integration/gocd-server/default.nix
@@ -72,7 +72,7 @@ in
 
       workDir = mkOption {
         default = "/var/lib/go-server";
-        type = types.str;
+        type = types.path;
         description = ''
           Specifies the working directory in which the Go.CD server java archive resides.
         '';
