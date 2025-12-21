From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arjun: 2.2.7-unstable-2025-02-20 -> 2.2.7
Date: Sun, 21 Dec 2025 08:36:33 +0000
Message-ID: <472910.patch.7dcf3e5e4f8a@nixpkgs.nixlore.dev>
In-Reply-To: <472910@nixpkgs.nixlore.dev>
References: <472910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472910/commits/7dcf3e5e4f8aa1403eddc2734bf8b2c5534a46a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arjun/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arjun/package.nix b/pkgs/by-name/ar/arjun/package.nix
index dfc864dffe38..d96de380362f 100644
--- a/pkgs/by-name/ar/arjun/package.nix
+++ b/pkgs/by-name/ar/arjun/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "arjun";
-  version = "2.2.7-unstable-2025-02-20";
+  version = "2.2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
