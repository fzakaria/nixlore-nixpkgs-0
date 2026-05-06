From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pykms: 0-unstable-2024-07-06 -> 1.0.1
Date: Wed, 06 May 2026 14:49:48 +0000
Message-ID: <517331.patch.8524c4066638@nixpkgs.nixlore.dev>
In-Reply-To: <517331@nixpkgs.nixlore.dev>
References: <517331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517331/commits/8524c406663829c952d9ec4be7b24a02e021c1ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pykms/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/py/pykms/package.nix b/pkgs/by-name/py/pykms/package.nix
index f172b7dd52d7..05d2ccda2f26 100644
--- a/pkgs/by-name/py/pykms/package.nix
+++ b/pkgs/by-name/py/pykms/package.nix
@@ -36,7 +36,7 @@ let
 in
 pypkgs.buildPythonApplication (finalAttrs: {
   pname = "pykms";
-  version = "0-unstable-2024-07-06";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "Py-KMS-Organization";
