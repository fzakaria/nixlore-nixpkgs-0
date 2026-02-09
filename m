From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/51] git-pw: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:41:34 +0000
Message-ID: <488870.patch.5adc6ca0d65a@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/5adc6ca0d65a5b317663c2796d06cacefb45547a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-pw/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-pw/package.nix b/pkgs/by-name/gi/git-pw/package.nix
index ead452311e50..ee710113a09d 100644
--- a/pkgs/by-name/gi/git-pw/package.nix
+++ b/pkgs/by-name/gi/git-pw/package.nix
@@ -12,7 +12,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   version = "2.7.1";
   pyproject = true;
 
-  PBR_VERSION = finalAttrs.version;
+  env.PBR_VERSION = finalAttrs.version;
 
   src = fetchFromGitHub {
     owner = "getpatchwork";
