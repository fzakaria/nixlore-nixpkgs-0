From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cambrinary: fix version scheme
Date: Thu, 16 Jul 2026 00:35:35 +0000
Message-ID: <542421.patch.6c6d469e85a9@nixpkgs.nixlore.dev>
In-Reply-To: <542421@nixpkgs.nixlore.dev>
References: <542421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542421/commits/6c6d469e85a99bf0510b3f65768d47cc83edb858
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cambrinary/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cambrinary/package.nix b/pkgs/by-name/ca/cambrinary/package.nix
index ffc6ff3bdae4..d68180dd58f0 100644
--- a/pkgs/by-name/ca/cambrinary/package.nix
+++ b/pkgs/by-name/ca/cambrinary/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "cambrinary";
-  version = "unstable-2023-07-16";
+  version = "0.1.3-unstable-2023-07-16";
   pyproject = true;
 
   src = fetchFromGitHub {
