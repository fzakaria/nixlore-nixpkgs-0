From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.fastmcp: enable __structuredAttrs
Date: Wed, 17 Jun 2026 13:42:47 +0000
Message-ID: <532679.patch.8b16e7b102de@nixpkgs.nixlore.dev>
In-Reply-To: <532679@nixpkgs.nixlore.dev>
References: <532679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532679/commits/8b16e7b102de4f78e1faf1d8b78d393097b5d26d
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastmcp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
index 5bd4e6b47837..531d87fdfc38 100644
--- a/pkgs/development/python-modules/fastmcp/default.nix
+++ b/pkgs/development/python-modules/fastmcp/default.nix
@@ -59,6 +59,7 @@ buildPythonPackage (finalAttrs: {
   pname = "fastmcp";
   version = "3.2.4";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "PrefectHQ";
