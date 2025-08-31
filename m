From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pentestgpt: unstable-2023-06-27 -> 1.0.0
Date: Sun, 31 Aug 2025 14:09:11 +0000
Message-ID: <438920.patch.4e538bebeaa2@nixpkgs.nixlore.dev>
In-Reply-To: <438920@nixpkgs.nixlore.dev>
References: <438920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438920/commits/4e538bebeaa23cf3e041b14260f6ee9fcfb45bec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pentestgpt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/pentestgpt/package.nix b/pkgs/by-name/pe/pentestgpt/package.nix
index 77f339398c32..73f278c3f26c 100644
--- a/pkgs/by-name/pe/pentestgpt/package.nix
+++ b/pkgs/by-name/pe/pentestgpt/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "pentestgpt";
-  version = "unstable-2023-06-27";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
