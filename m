From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/90] nixos/gitlab: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:15:37 +0000
Message-ID: <450933.patch.33abff6e3dbe@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/33abff6e3dbef187449c4a8e2783412dc7fcf1fc
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 127a7e73e83e..681ced281190 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -318,7 +318,7 @@ in
       packages.pages = mkPackageOption pkgs "gitlab-pages" { };
 
       statePath = mkOption {
-        type = types.str;
+        type = types.path;
         default = "/var/gitlab/state";
         description = ''
           GitLab state directory. Configuration, repositories and
