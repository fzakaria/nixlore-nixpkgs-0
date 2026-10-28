From: "Joseph LaFreniere" <git@lafreniere.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] actionlint: add maintainer
Date: Wed, 28 Oct 2026 22:20:40 +0000
Message-ID: <580257.patch.f17de54389f0@nixpkgs.nixlore.dev>
In-Reply-To: <580257@nixpkgs.nixlore.dev>
References: <580257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580257/commits/f17de54389f0c514c0f177f0d407cae681d2801b
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/actionlint/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ac/actionlint/package.nix b/pkgs/by-name/ac/actionlint/package.nix
index d08a0a1e8c09..d89efa4b84b0 100644
--- a/pkgs/by-name/ac/actionlint/package.nix
+++ b/pkgs/by-name/ac/actionlint/package.nix
@@ -55,7 +55,7 @@ buildGoModule (finalAttrs: {
     description = "Static checker for GitHub Actions workflow files";
     changelog = "https://github.com/kjanat/actionlint/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ lafrenierejm ];
     mainProgram = "actionlint";
   };
 })
