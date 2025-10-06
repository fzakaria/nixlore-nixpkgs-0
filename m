From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.datalad-next: 1.6.0-unstable-2026-11-11 -> 1.6.0
Date: Mon, 06 Oct 2025 14:13:41 +0000
Message-ID: <449152.patch.77d567de6802@nixpkgs.nixlore.dev>
In-Reply-To: <449152@nixpkgs.nixlore.dev>
References: <449152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449152/commits/77d567de6802e11df0f3b9628fcae3e55431493e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datalad-next/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/datalad-next/default.nix b/pkgs/development/python-modules/datalad-next/default.nix
index aa66b2447cd7..b435c61c0577 100644
--- a/pkgs/development/python-modules/datalad-next/default.nix
+++ b/pkgs/development/python-modules/datalad-next/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage {
   pname = "datalad-next";
-  version = "1.6.0-unstable-2026-11-11";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
