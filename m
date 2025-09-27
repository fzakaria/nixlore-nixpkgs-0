From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urh: 2.9.8-unstable-2025-07-31 -> 2.9.8
Date: Sat, 27 Sep 2025 06:53:48 +0000
Message-ID: <446555.patch.bcb59e27b545@nixpkgs.nixlore.dev>
In-Reply-To: <446555@nixpkgs.nixlore.dev>
References: <446555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446555/commits/bcb59e27b5450fea883894e72c822c46a448d8bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urh/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ur/urh/package.nix b/pkgs/by-name/ur/urh/package.nix
index 24996203f532..4bc8eb1b4450 100644
--- a/pkgs/by-name/ur/urh/package.nix
+++ b/pkgs/by-name/ur/urh/package.nix
@@ -19,7 +19,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "urh";
-  version = "2.9.8-unstable-2025-07-31";
+  version = "2.9.8";
   pyproject = true;
 
   src = fetchFromGitHub {
