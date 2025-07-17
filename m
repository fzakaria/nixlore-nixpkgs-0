From: "jack" <github@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fosrl-newt: fix version replacement
Date: Thu, 17 Jul 2025 11:20:58 +0000
Message-ID: <426070.patch.f13e2ed4e458@nixpkgs.nixlore.dev>
In-Reply-To: <426070@nixpkgs.nixlore.dev>
References: <426070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426070/commits/f13e2ed4e4589eae50fe28ada829b10480f7b61c
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fosrl-newt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/fosrl-newt/package.nix b/pkgs/by-name/fo/fosrl-newt/package.nix
index e0039207108e..fbd7b30bfa16 100644
--- a/pkgs/by-name/fo/fosrl-newt/package.nix
+++ b/pkgs/by-name/fo/fosrl-newt/package.nix
@@ -20,7 +20,7 @@ buildGoModule rec {
 
   postPatch = ''
     substituteInPlace main.go \
-      --replace-fail "replaceme" "${version}"
+      --replace-fail "version_replaceme" "${version}"
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
