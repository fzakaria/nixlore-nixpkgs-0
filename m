From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krr: fix build
Date: Tue, 27 Oct 2026 20:59:49 +0000
Message-ID: <579791.patch.c222ff91bc2f@nixpkgs.nixlore.dev>
In-Reply-To: <579791@nixpkgs.nixlore.dev>
References: <579791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579791/commits/c222ff91bc2f39d73c1cfc231ac72ce049541e48
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krr/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/kr/krr/package.nix b/pkgs/by-name/kr/krr/package.nix
index eb609da4881b..aa22685c9798 100644
--- a/pkgs/by-name/kr/krr/package.nix
+++ b/pkgs/by-name/kr/krr/package.nix
@@ -80,6 +80,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   ];
 
   nativeCheckInputs = with pythonPackages; [
+    click
     pytest-asyncio
     pytestCheckHook
   ];
