From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-relevant-history: 2022-09-15 -> 1.0.0
Date: Tue, 26 Aug 2025 23:07:00 +0000
Message-ID: <437324.patch.30558e1b8003@nixpkgs.nixlore.dev>
In-Reply-To: <437324@nixpkgs.nixlore.dev>
References: <437324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437324/commits/30558e1b8003321797e2c4beddcb24d761cc54ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-relevant-history/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-relevant-history/package.nix b/pkgs/by-name/gi/git-relevant-history/package.nix
index 19e2fd92b140..dd018a437e1c 100644
--- a/pkgs/by-name/gi/git-relevant-history/package.nix
+++ b/pkgs/by-name/gi/git-relevant-history/package.nix
@@ -8,7 +8,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "git-relevant-history";
-  version = "2022-09-15";
+  version = "1.0.0";
   format = "setuptools";
   src = fetchFromGitHub {
     owner = "rainlabs-eu";
