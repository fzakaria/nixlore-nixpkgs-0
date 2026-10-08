From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] kubexhunt: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:35 +0000
Message-ID: <571869.patch.0d3c46d2e5d7@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/0d3c46d2e5d77ffd850c751086e1ba1eb3e49497
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubexhunt/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ku/kubexhunt/package.nix b/pkgs/by-name/ku/kubexhunt/package.nix
index 700b99f407c2..32169ded49ad 100644
--- a/pkgs/by-name/ku/kubexhunt/package.nix
+++ b/pkgs/by-name/ku/kubexhunt/package.nix
@@ -11,8 +11,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "2.1";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "mr-xhunt";
     repo = "kubeXhunt";
