From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.columnize: 0.3.11 -> 3.11
Date: Mon, 24 Nov 2025 11:46:00 +0000
Message-ID: <464550.patch.231f050c9a7a@nixpkgs.nixlore.dev>
In-Reply-To: <464550@nixpkgs.nixlore.dev>
References: <464550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464550/commits/231f050c9a7afdca7d4686e392012c8fa22cdd40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/columnize/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/columnize/default.nix b/pkgs/development/python-modules/columnize/default.nix
index e33ac648ad68..c46dd772e997 100644
--- a/pkgs/development/python-modules/columnize/default.nix
+++ b/pkgs/development/python-modules/columnize/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "columnize";
-  version = "0.3.11";
+  version = "3.11";
   pyproject = true;
 
   src = fetchFromGitHub {
