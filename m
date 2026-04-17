From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitlab-triage: add xanderio as maintainer
Date: Fri, 17 Apr 2026 10:56:42 +0000
Message-ID: <510852.patch.537e03fb98ff@nixpkgs.nixlore.dev>
In-Reply-To: <510852@nixpkgs.nixlore.dev>
References: <510852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510852/commits/537e03fb98ff334e8db5b21d3a3229e58075f32e
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab-triage/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitlab-triage/package.nix b/pkgs/by-name/gi/gitlab-triage/package.nix
index 995cb334dda8..34663b44d5df 100644
--- a/pkgs/by-name/gi/gitlab-triage/package.nix
+++ b/pkgs/by-name/gi/gitlab-triage/package.nix
@@ -15,7 +15,7 @@ bundlerApp {
     description = "GitLab's issues and merge requests triage, automated";
     homepage = "https://gitlab.com/gitlab-org/ruby/gems/gitlab-triage";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ xanderio ];
     mainProgram = "gitlab-triage";
   };
 }
