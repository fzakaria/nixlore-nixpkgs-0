From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/90] nixos/svnserve: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:15:56 +0000
Message-ID: <450933.patch.7815e615fb6c@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/7815e615fb6cec8a8c13738a67edba0f3c8330a9
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/svnserve.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/svnserve.nix b/nixos/modules/services/misc/svnserve.nix
index b72e6186c1cd..7f0e162a8aa1 100644
--- a/nixos/modules/services/misc/svnserve.nix
+++ b/nixos/modules/services/misc/svnserve.nix
@@ -26,7 +26,7 @@ in
       };
 
       svnBaseDir = lib.mkOption {
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/repos";
         description = "Base directory from which Subversion repositories are accessed.";
       };
